class_name Mestre
extends Control

@export var file_explorer: FileDialog
@export var button: Button
@export var texture: Sprite2D
@export var placeHolder_respice: CharacterDataResource

func _ready() -> void:
	button.pressed.connect(open_file_explorer)
	file_explorer.file_selected.connect(print_file)

func open_file_explorer() -> void:
	file_explorer.popup_centered()
	
func print_file(caminho) -> void:
	var image = Image.new()
	var err := image.load(caminho)
	if err != OK:
		push_error("Imagem nao carregou")
	var image_texture = ImageTexture.create_from_image(image)
	texture.texture = image_texture
	SaveManager.salvar_ficha(placeHolder_respice)
	display_character_info(placeHolder_respice)

func display_character_info(ficha: CharacterDataResource) -> void:
	print("Classe: " + ficha.classe.name_da_classe)
	print("Descricao: " + ficha.classe.descricao)
