class_name Mestre
extends Control

# Tela do MESTRE (por enquanto, usada para testes):
# - escolher uma imagem do computador e mostrar na tela;
# - testar o RollSystem com uma ficha de exemplo.

@export var file_explorer: FileDialog
@export var button: Button
@export var texture: Sprite2D
# Ficha de exemplo usada nos testes.
@export var placeHolder_respice: CharacterDataResource
@export var teste_roll_system: Button
@export var ataque_basico: AbilityData
@export var test_espada_curta: EquipmentData
@export var teste_de_teste: RollFormulaData

func _ready() -> void:
	var resultado := RollSystem.rolar_teste(placeHolder_respice, teste_de_teste, RollFormulaData.ModoTeste.DESVANTAGEM)
	$RichTextLabel.text = RegrasUI.descrever_teste(resultado)
	teste_roll_system.pressed.connect(testar_roll_system)
	button.pressed.connect(open_file_explorer)
	file_explorer.file_selected.connect(print_file)

# Abre a janela de escolher arquivo.
func open_file_explorer() -> void:
	file_explorer.popup_centered()

# Chamada quando um arquivo é escolhido: carrega a imagem, mostra na tela,
# salva a ficha de exemplo e imprime os dados da classe dela.
func print_file(caminho) -> void:
	var image = Image.new()
	var err := image.load(caminho)
	if err != OK:
		push_error("Imagem nao carregou")
	var image_texture = ImageTexture.create_from_image(image)
	texture.texture = image_texture
	SaveManager.salvar_ficha(placeHolder_respice)
	display_character_info(placeHolder_respice)

# Imprime no Output a classe e a descrição da ficha.
func display_character_info(ficha: CharacterDataResource) -> void:
	pass

# Rola um teste com desvantagem e imprime o resultado no Output.
func testar_roll_system() -> void:
	var teste = RollSystem.rolar_teste(placeHolder_respice, teste_de_teste, RollFormulaData.ModoTeste.DESVANTAGEM)
	print(teste)
	#var teste = AbilitySystem.executar_habilidade(placeHolder_respice, ataque_basico, test_espada_curta)
	#print(teste)
