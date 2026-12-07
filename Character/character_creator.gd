extends Control

@export var start_creating_button: Button
@export var referencia_nome: TextEdit
@export var referencia_da_nova_ficha: CharacterDataResource

func _ready() -> void:
	CharacterManager.character_resource_data = referencia_da_nova_ficha

func _on_button_pressed() -> void:
	SaveManager.salvar_ficha(referencia_da_nova_ficha)
	CharacterManager.character_resource_data.nome = referencia_nome.text
	print(CharacterManager.character_resource_data.nome)
