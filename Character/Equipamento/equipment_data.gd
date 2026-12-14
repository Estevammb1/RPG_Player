class_name EquipmentData
extends Resource

# Os dados de um EQUIPAMENTO (arma, escudo...).
# Cada equipamento é um arquivo .tres preenchido no Inspector.


# Define qual atributo a arma usa no dano (ver AbilitySystem):
enum Afinidade {
	BRUTAL,    # usa Força
	RAPIDA,    # usa Agilidade
	ACUIDADE,  # usa o maior entre Força e Agilidade
	MAGICA     # usa Inteligência
}



enum Alcance {
	NENHUM,
	CORPO_A_CORPO,
	DISTANCIA
}

# Quantas mãos o equipamento ocupa.
enum Empunhadura {
	VERSATIL,  # pode ser usado com uma ou duas mãos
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
# Distância máxima do ataque (usado quando o alcance é DISTANCIA).
@export var distancia_alcance: int = 0
# Os dados de dano da arma (ex.: 1d6 cortante).
@export var componentes_de_dano: Array[RollComponentData] = []


@export_category("Habilidades")
# Habilidades que o personagem ganha ao usar este equipamento.
@export var habilidades_concedidas: Array[AbilityData] = []
