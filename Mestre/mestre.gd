class_name Mestre
extends Control

@export var file_explorer: FileDialog
@export var button: Button
@export var texture: Sprite2D
@export var placeHolder_respice: CharacterDataResource
@export var teste_roll_system: Button
@export var golpe_debilitante: AbilityData
@export var test_espada_curta: EquipmentData


func _ready() -> void:
	teste_roll_system.pressed.connect(testar_roll_system)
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


func testar_roll_system() -> void:
	var formula = golpe_debilitante.rolagens
	var resultado = RollSystem.rolar_formula(formula[0], placeHolder_respice)
	print(resultado)
