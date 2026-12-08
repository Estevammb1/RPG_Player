class_name CharacterDataResource
extends Resource


@export_category("Character Info")
@export var caminho_da_imagem: String = ""
@export var id: String = ""
@export var nome: String
@export var nivel: int
@export var experiencia: int
@export var classe: CharacterClassData
# depois trocar para recurso

@export_category("Character Numbers")
@export var vida_maxima: int
@export var vida_atual: int
@export var mana_maxima: int
@export var mana_atual: int

@export_category("Character Abilities")
@export var forca: int
@export var agilidade: int
@export var resistencia: int
@export var inteligencia: int
@export var carisma: int
@export var instinto: int
