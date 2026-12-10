class_name AbilitySystem
extends RefCounted


static func executar_habilidade(
	personagem: CharacterDataResource,
	habilidade: AbilityData,
	equipamento: EquipmentData = null
) -> Dictionary:
	
	var componentes_de_dano_finais: Array[RollComponentData] = []
	var rolagens_finais: Array[RollFormulaData] = []
	
	
	# 1. Valida como a habilidade utiliza equipamento.
	match habilidade.uso_de_equipamento:
		AbilityData.UsoEquipamento.OBRIGATORIO:
			if equipamento == null:
				print("Essa habilidade exige um equipamento.")
				return {}
		
		AbilityData.UsoEquipamento.NAO_USA:
			equipamento = null
		
		AbilityData.UsoEquipamento.OPCIONAL:
			pass
	
	
	# 2. Prepara os componentes do equipamento, caso exista.
	if equipamento != null:
		for componente_original in equipamento.componentes_de_dano:
			var componente_copia := (
				componente_original.duplicate(true) as RollComponentData
			)
			
			match equipamento.afinidade:
				EquipmentData.Afinidade.BRUTAL:
					componente_copia.atributo = (
						RollComponentData.Atributo.FORCA
					)
				
				EquipmentData.Afinidade.RAPIDA:
					componente_copia.atributo = (
						RollComponentData.Atributo.AGILIDADE
					)
				
				EquipmentData.Afinidade.ACUIDADE:
					if personagem.forca >= personagem.agilidade:
						componente_copia.atributo = (
							RollComponentData.Atributo.FORCA
						)
					else:
						componente_copia.atributo = (
							RollComponentData.Atributo.AGILIDADE
						)
				
				EquipmentData.Afinidade.MAGICA:
					componente_copia.atributo = (
						RollComponentData.Atributo.INTELIGENCIA
					)
			
			componentes_de_dano_finais.append(componente_copia)

	# 3. Copia as fórmulas próprias da habilidade.
	for formula_original in habilidade.rolagens:
		var formula_copia := (
			formula_original.duplicate(true) as RollFormulaData
		)
		
		# Acrescenta o equipamento apenas à fórmula marcada.
		if formula_copia.recebe_componentes_do_equipamento:
			formula_copia.componentes.append_array(
				componentes_de_dano_finais
			)
		
		rolagens_finais.append(formula_copia)
	# 4. Próximo passo:
	# Executar cada fórmula de rolagens_finais no RollSystem.
	var resultados_finais: Array[Dictionary] = []

	for formula_final in rolagens_finais:
		var resultado_da_formula: Dictionary = RollSystem.rolar_formula(
		formula_final,
		personagem
	)
		resultados_finais.append(resultado_da_formula)

# Retorna o resultado completo da habilidade.
	return {
		"id": habilidade.id,
		"nome": habilidade.nome,
		"resultados": resultados_finais
	}
