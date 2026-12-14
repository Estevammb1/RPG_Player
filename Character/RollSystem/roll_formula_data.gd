class_name RollFormulaData
extends Resource

# Uma ROLAGEM completa, feita de vários componentes (RollComponentData).
# Ex.: o dano de um ataque = 1d8 cortante + 1d4 fogo.


# Para que serve o resultado desta rolagem.
enum TipoResultado {
	TESTE,
	DANO,
	CURA,
	OUTRO
}

# VANTAGEM: rola um dado a mais e descarta o menor.
# DESVANTAGEM: rola um dado a mais e descarta o maior.
enum ModoTeste { NORMAL, VANTAGEM, DESVANTAGEM }



@export var modo_teste: ModoTeste = ModoTeste.NORMAL

@export_category("Identificação")

@export var id: StringName = &""
@export var nome: String = ""


@export_category("Fórmula")
@export var tipo_de_resultado: TipoResultado = TipoResultado.TESTE
# Se marcado, o dano da arma é somado a esta fórmula (ver AbilitySystem).
@export var recebe_componentes_do_equipamento: bool = false
@export var componentes: Array[RollComponentData] = []
