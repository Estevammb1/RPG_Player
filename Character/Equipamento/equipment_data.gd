class_name EquipmentData
extends Resource


enum Alcance {
	NENHUM,
	CORPO_A_CORPO,
	DISTANCIA
}


@export_category("Informações")
@export var id: StringName = &""
@export var nome: String = ""
@export_multiline var descricao: String = ""
@export var imagem: Texture2D


@export_category("Combate")
@export var alcance: Alcance = Alcance.NENHUM
@export var distancia_alcance: int = 0
@export var componentes_de_dano: Array[RollComponentData] = []


@export_category("Habilidades")
@export var habilidades_concedidas: Array[AbilityData] = []
