class_name EquipmentData
extends Resource



enum Afinidade {
	BRUTAL,
	RAPIDA,
	ACUIDADE,
	MAGICA
}



enum Alcance {
	NENHUM,
	CORPO_A_CORPO,
	DISTANCIA
}

enum Empunhadura {
	VERSATIL,
	UMA_MAO,
	DUAS_MAOS
}

@export_category("Informações")
@export var id: StringName = &""
@export var nome: String = ""
@export_multiline var descricao: String = ""
@export var imagem: Texture2D
@export var empunhadura: Empunhadura = Empunhadura.VERSATIL
@export var afinidade: Afinidade = Afinidade.ACUIDADE

@export_category("Combate")
@export var alcance: Alcance = Alcance.NENHUM
@export var distancia_alcance: int = 0
@export var componentes_de_dano: Array[RollComponentData] = []


@export_category("Habilidades")
@export var habilidades_concedidas: Array[AbilityData] = []
