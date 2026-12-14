class_name CharacterDataResource
extends Resource


@export_category("Character Info")
@export var caminho_da_imagem: String = ""
@export var id: String = ""
@export var nome: String
@export var nivel: int
@export var experiencia: int
@export var classe: CharacterClassData

@export_category("Character Numbers")
@export var vida_maxima: int
@export var vida_atual: int

@export_category("Character Resources")
# Chave = id do recurso (ex.: &"stamina"). Valor = quantidade.
# Ficam na ficha (e não só na classe) porque podem mudar por escolhas,
# como o Devoto de Vareth, que tem +1 de Fé máxima.
@export var recursos_maximos: Dictionary[StringName, int] = {}
@export var recursos_atuais: Dictionary[StringName, int] = {}

@export_category("Character Abilities")
@export var forca: int
@export var agilidade: int
@export var vigor: int
@export var inteligencia: int
@export var carisma: int
@export var instinto: int
@export var forca_de_vontade: int


func aplicar_recurso_da_classe(classe_escolhida: CharacterClassData) -> void:
	if classe_escolhida ==  null:
		return
	for recurso in classe_escolhida.recursos:
		recursos_maximos[recurso.id] = recurso.maximo
		recursos_atuais[recurso.id] = recurso.valor_inicial
