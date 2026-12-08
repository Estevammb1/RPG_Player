class_name AbilitySystem

extends RefCounted


static func executar_habilidade(
	personagem: CharacterDataResource,
	habilidade: AbilityData,
	equipamento: EquipmentData = null
) -> Dictionary:
	
	match habilidade.uso_de_equipamento:
		AbilityData.UsoEquipamento.OBRIGATORIO:
			if equipamento == null:
				print("Essa habilidade exige um equipamento.")
				return {}
		
		AbilityData.UsoEquipamento.NAO_USA:
			equipamento = null
		
		AbilityData.UsoEquipamento.OPCIONAL:
			pass
	
	# A partir daqui:
	# OBRIGATORIO sempre terá equipamento.
	# NAO_USA sempre terá equipamento nulo.
	# OPCIONAL poderá ter um equipamento ou ser nulo.
	
	return {}
