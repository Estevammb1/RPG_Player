class_name RegrasPersonagem
extends RefCounted

# Fórmulas de criação de personagem do GaneAvar.
#
# As funções são "static": pertencem à classe, não a um objeto.
# Por isso dá para chamar de qualquer lugar do projeto assim:
#     RegrasPersonagem.calcular_vida_maxima(3, 0)
# sem precisar criar nada antes.

const VIDA_INICIAL := 16          # parte fixa do PV, igual para todos
const VIDA_POR_VIGOR := 3         # quanto cada ponto de Vigor vale em PV
const MOVIMENTO_BASE := 5         # metros
const ESQUIVA_BASE := 10


# PV máximo = 16 + 3 × Vigor + vida_base da classe
static func calcular_vida_maxima(vigor: int, vida_base: int) -> int:
	var total_de_vida: int = vigor * VIDA_POR_VIGOR + VIDA_INICIAL + vida_base
	return total_de_vida


# Movimento = 5 + Agilidade (em metros)
static func calcular_movimento(agilidade: int) -> int:
	var movimento_total: int = MOVIMENTO_BASE + agilidade
	return movimento_total


# Esquiva = 10 + piso(Agilidade ÷ 2)   (sem armadura, por enquanto)
static func calcular_esquiva(agilidade: int) -> int:
	var esquiva_total: int = ESQUIVA_BASE + floori(agilidade / 2.0)
	return esquiva_total
