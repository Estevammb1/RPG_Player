class_name GerenciadorDeEquipamento
extends RefCounted

# Responde perguntas sobre o que o personagem tem equipado.
# Não guarda nada: toda vez olha os slots da ficha e calcula na hora.
# Assim, trocar um equipamento já muda a próxima resposta.
# Funções "static": chame direto, ex.: GerenciadorDeEquipamento.obter_bonus(...)


# Soma o valor de todos os modificadores de um alvo nos itens equipados.
# Ex.: armadura +2 Defesa e capacete +1 Defesa -> obter_bonus(ficha, DEFESA) = 3
static func obter_bonus(ficha: CharacterDataResource, alvo: ModificadorData.Alvo) -> int:
	var total: int = 0
	var lista_de_equipamentos := ficha.equipamentos_equipados()
	var lista_de_modificadores: Array[ModificadorData]
	for equipamento in lista_de_equipamentos:
		lista_de_modificadores.append_array(equipamento.modificadores)
	for modificador in lista_de_modificadores:
		if modificador == null:
			continue
		if modificador.alvo == alvo:
			total += modificador.valor
	return total


# Junta as habilidades que os itens equipados concedem (EquipmentData.habilidades_concedidas).
static func obter_habilidades_concedidas(ficha: CharacterDataResource) -> Array[AbilityData]:
	var lista_de_equipamentos: = ficha.equipamentos_equipados()
	var lista_de_habilidades: Array[AbilityData]
	for equipamento in lista_de_equipamentos:
		for habilidade in equipamento.habilidades_concedidas:
			if habilidade == null:
				continue
			if lista_de_habilidades.has(habilidade):
				continue
			lista_de_habilidades.append(habilidade)
	return lista_de_habilidades


# Diz se um item pode ir para um slot da ficha.
# Ex.: um ACESSORIO pode ir em ACESSORIO_1 ou ACESSORIO_2, mas não em BOTAS.
static func pode_equipar(item: EquipmentData, slot: CharacterDataResource.Slot) -> bool:
	if item == null:
		push_error("Gerenciador de equipamento (pode equipar): falhou na tentativa de equipar")
		return false
	match item.tipo:
		EquipmentData.Tipo.NENHUM:
			pass
		EquipmentData.Tipo.ARMA:
			if slot == CharacterDataResource.Slot.MAO_PRINCIPAL:
				return true
			if slot == CharacterDataResource.Slot.MAO_SECUNDARIA:
				return true
		EquipmentData.Tipo.ARMADURA:
			if slot == CharacterDataResource.Slot.ARMADURA:
				return true
		EquipmentData.Tipo.BOTAS:
			if slot == CharacterDataResource.Slot.BOTAS:
				return true
		EquipmentData.Tipo.CAPACETE:
			if slot == CharacterDataResource.Slot.CAPACETE:
				return true
		EquipmentData.Tipo.LUVAS:
			if slot == CharacterDataResource.Slot.LUVAS:
				return true
		EquipmentData.Tipo.ACESSORIO:
			if slot == CharacterDataResource.Slot.ACESSORIO_1:
				return true
			if slot == CharacterDataResource.Slot.ACESSORIO_2:
				return true
		
	return false
