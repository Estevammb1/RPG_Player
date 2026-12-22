class_name RollSystem
extends RefCounted

# Rola os dados do jogo. Recebe fórmulas/componentes e o personagem,
# e devolve dicionários com tudo o que aconteceu (dados, atributo, total...).
# Funções "static": chame direto, ex.: RollSystem.rolar_teste(...)






static  func obter_atributo_bonus(
	atributo: RollComponentData.Atributo,
	personagem: CharacterDataResource
) -> int:
	match atributo:
		RollComponentData.Atributo.FORCA:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.FORCA)

		RollComponentData.Atributo.AGILIDADE:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.AGILIDADE)

		RollComponentData.Atributo.VIGOR:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.VIGOR)

		RollComponentData.Atributo.INTELIGENCIA:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.INTELIGENCIA)

		RollComponentData.Atributo.CARISMA: 
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.CARISMA)

		RollComponentData.Atributo.INSTINTO:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.INSTINTO)

		RollComponentData.Atributo.FORCA_DE_VONTADE:
			return GerenciadorDeEquipamento.obter_bonus(personagem, ModificadorData.Alvo.FORCA_DE_VONTADE)

		_:
			return 0



static func obter_atributo_base(
	atributo: RollComponentData.Atributo,
	personagem: CharacterDataResource
) -> int:
	match atributo:
		RollComponentData.Atributo.FORCA:
			return personagem.forca

		RollComponentData.Atributo.AGILIDADE:
			return personagem.agilidade

		RollComponentData.Atributo.VIGOR:
			return personagem.vigor 

		RollComponentData.Atributo.INTELIGENCIA:
			return personagem.inteligencia 

		RollComponentData.Atributo.CARISMA: 
			return personagem.carisma

		RollComponentData.Atributo.INSTINTO:
			return personagem.instinto

		RollComponentData.Atributo.FORCA_DE_VONTADE:
			return personagem.forca_de_vontade 

		_:
			return 0


# Devolve o valor do atributo do personagem (ex.: FORCA -> personagem.forca).
# NENHUM (ou qualquer outro) devolve 0.
static func obter_valor_do_atributo(
	atributo: RollComponentData.Atributo,
	personagem: CharacterDataResource
) -> int:
	return obter_atributo_base(atributo, personagem) + obter_atributo_bonus(atributo, personagem)
	
	
# Rola UM componente: os dados + atributo + modificador fixo.
static func rolar_componente(
	componente: RollComponentData,
	personagem: CharacterDataResource
) -> Dictionary:
	var resultados_dos_dados: Array[int] = []
	var total_dos_dados: int = 0
	# Rola cada dado e vai somando.
	for contador in range(componente.quantidade_de_dados):
		var resultado: int = randi_range(1, componente.faces_do_dado)

		resultados_dos_dados.append(resultado)
		total_dos_dados += resultado
	var valor_do_atributo: int = obter_valor_do_atributo(
		componente.atributo,
		personagem
	)

	var total: int = (
		total_dos_dados
		+ valor_do_atributo
		+ componente.modificador_fixo
	)

	return {
		"resultados_dos_dados": resultados_dos_dados,
		"componente_base": componente.base_do_teste,
		"total_dos_dados": total_dos_dados,
		"valor_do_atributo": valor_do_atributo,
		"valor_do_atributo_base": obter_atributo_base(componente.atributo, personagem),
		"valor_do_atributo_bonus": obter_atributo_bonus(componente.atributo, personagem),
		"atributo_nome": obter_nome_do_enum(RollComponentData.Atributo, componente.atributo),
		"modificador_fixo": componente.modificador_fixo,
		"tipo_de_dano": componente.tipo_de_dano,
		"tipo_de_dano_nome": obter_nome_do_enum(RollComponentData.TipoDano, componente.tipo_de_dano),
		"total": total
	}


# Rola TODOS os componentes de uma fórmula (usado para dano/cura).
# Além do total geral, separa os totais por tipo de dano.
static func rolar_formula(
	formula: RollFormulaData,
	personagem: CharacterDataResource
) -> Dictionary:
	var resultados_dos_componentes: Array[Dictionary] = []
	# Chave = tipo de dano, valor = soma daquele tipo. Ex.: {CORTANTE: 7, FOGO: 3}
	var totais_por_tipo: Dictionary = {}
	var total_geral: int = 0

	for componente in formula.componentes:
		if componente == null:
			continue

		var resultado: Dictionary = rolar_componente(
			componente,
			personagem
		)

		resultados_dos_componentes.append(resultado)
		total_geral += resultado["total"]

		var tipo_de_dano: int = resultado["tipo_de_dano"]

		# Primeira vez desse tipo: cria a entrada com 0 antes de somar.
		if not totais_por_tipo.has(tipo_de_dano):
			totais_por_tipo[tipo_de_dano] = 0

		totais_por_tipo[tipo_de_dano] += resultado["total"]

	return {
		"id": formula.id,
		"nome": formula.nome,
		"tipo_de_resultado": formula.tipo_de_resultado,
		"tipo_de_resultado_nome": obter_nome_do_enum(RollFormulaData.TipoResultado, formula.tipo_de_resultado),
		"componentes": resultados_dos_componentes,
		"totais_por_tipo": totais_por_tipo,
		"total_geral": total_geral
	}

# Transforma o número de um enum no nome dele. Ex.: 1 -> "CORTANTE".
static func obter_nome_do_enum(
	enum_dados: Dictionary,
	valor: int
) -> String:
	var nome = enum_dados.find_key(valor)

	if nome == null:
		return "DESCONHECIDO"

	return str(nome)


# Rola um TESTE (ex.: acerto). O componente marcado como base_do_teste
# recebe vantagem/desvantagem; os outros são rolados normalmente.
static func rolar_teste(
	personagem: CharacterDataResource,
	formula: RollFormulaData,
	modo: RollFormulaData.ModoTeste
) -> Dictionary:
	var resultados_das_rolagens: Array[Dictionary] = []
	var resultado_final_do_teste: int = 0
	var dados_mantidos_teste: Array[int] = []
	var dado_descartado: int = 0
	var resultado_base: int = 0
	var resultado_bonus: int = 0
	for componente in formula.componentes:
		if componente == null:
			continue
		if componente.base_do_teste:
			var resultado: Dictionary = rolar_componente_base_do_teste(componente, personagem, modo)
			resultados_das_rolagens.append(resultado)
			resultado_final_do_teste += resultado["total"]
			resultado_base += resultado["total"]
			dados_mantidos_teste = resultado["dados_mantidos"]
			dado_descartado = resultado["dado_descartado"]
		else:
			var resultado: Dictionary = rolar_componente(componente, personagem)
			resultados_das_rolagens.append(resultado)
			resultado_final_do_teste += resultado["total"]
			resultado_bonus += resultado["total"]
	return {
		"id": formula.id,
		"nome": formula.nome,
		"tipo_de_resultado": formula.tipo_de_resultado,
		"tipo_de_resultado_nome": obter_nome_do_enum(RollFormulaData.TipoResultado, formula.tipo_de_resultado),
		"resultados_das_rolagens": resultados_das_rolagens,
		"resultado_base": resultado_base,
		"resultado_bonus": resultado_bonus,
		"total_geral": resultado_final_do_teste,
		"modo": obter_nome_do_enum(RollFormulaData.ModoTeste, modo),
		"dados_mantidos": dados_mantidos_teste,
		"dado_descartado": dado_descartado
	}



# Rola o componente principal do teste aplicando vantagem/desvantagem:
# rola um dado extra e descarta o menor (vantagem) ou o maior (desvantagem).
static func rolar_componente_base_do_teste(
	componente: RollComponentData,
	personagem: CharacterDataResource,
	modo: RollFormulaData.ModoTeste
) -> Dictionary:
	var resultado := rolar_componente(componente, personagem)
	var dados_rolados: Array[int] = resultado["resultados_dos_dados"]
	var dados_mantidos: Array[int] = dados_rolados.duplicate()
	resultado["dado_descartado"] = 0

	if modo != RollFormulaData.ModoTeste.NORMAL and not dados_rolados.is_empty():
		var dado_extra := randi_range(1, componente.faces_do_dado)
		dados_rolados.append(dado_extra)
		dados_mantidos.append(dado_extra)

		# Vantagem descarta o menor; desvantagem descarta o maior.
		var descartado: int = dados_mantidos.min()
		if modo == RollFormulaData.ModoTeste.DESVANTAGEM:
			descartado = dados_mantidos.max()

		dados_mantidos.erase(descartado)
		resultado["dado_descartado"] = descartado

		# O total já inclui os dados originais, o atributo e o bônus fixo.
		var ajuste := dado_extra - descartado
		resultado["total_dos_dados"] += ajuste
		resultado["total"] += ajuste

	resultado["dados_mantidos"] = dados_mantidos
	return resultado
