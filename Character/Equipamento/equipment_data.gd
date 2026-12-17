class_name EquipmentData
extends Resource

# Os dados de um EQUIPAMENTO (arma, escudo...).
# Cada equipamento é um arquivo .tres preenchido no Inspector.


# Que tipo de item é. Decide em quais slots da ficha ele pode ir
# (ver GerenciadorDeEquipamento.pode_equipar).
enum Tipo {
	NENHUM,
	ARMA,       # mão principal ou secundária
	ARMADURA,   # conjunto: peitoral, coxa e canela
	BOTAS,
	CAPACETE,
	LUVAS,
	ACESSORIO,  # vai em qualquer um dos 2 slots de acessório
}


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
@export var tipo: Tipo = Tipo.NENHUM
@export var empunhadura: Empunhadura = Empunhadura.VERSATIL
@export var afinidade: Afinidade = Afinidade.ACUIDADE

@export_category("Combate")
@export var alcance: Alcance = Alcance.NENHUM
# Distância máxima do ataque (usado quando o alcance é DISTANCIA).
@export var distancia_alcance: int = 0
# Os dados de dano da arma (ex.: 1d6 cortante).
@export var componentes_de_dano: Array[RollComponentData] = []


@export_category("Modificadores")
# Bônus fixos, aplicados automaticamente enquanto o item está equipado.
@export var modificadores: Array[ModificadorData] = []
# Efeitos que dependem da situação (ex.: "+2 de dano contra mortos-vivos").
# Só texto: o jogador aplica na mão, no combate, quando o mestre confirmar.
@export_multiline var efeito_situacional: String = ""


@export_category("Habilidades")
# Habilidades que o personagem ganha ao usar este equipamento.
@export var habilidades_concedidas: Array[AbilityData] = []
