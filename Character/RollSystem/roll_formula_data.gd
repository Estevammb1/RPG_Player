class_name RollFormulaData
extends Resource


enum TipoResultado {
	TESTE,
	DANO,
	CURA,
	OUTRO
}




@export_category("Identificação")

@export var id: StringName = &""
@export var nome: String = ""


@export_category("Fórmula")
@export var tipo_de_resultado: TipoResultado = TipoResultado.TESTE
@export var recebe_componentes_do_equipamento: bool = false
@export var componentes: Array[RollComponentData] = []
