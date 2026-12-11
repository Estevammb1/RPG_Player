extends VBoxContainer


@export var personagem: CharacterDataResource
@onready var mais_forca: Button = $Forca/MaisForca
@onready var quantidade_forca: Label = $Forca/QuantidadeForca
@onready var menos_forca: Button = $Forca/MenosForca


func _ready() -> void:
	mais_forca.connect("pressed", pressed_mais_forca)
	menos_forca.connect("pressed", pressed_menos_forca)


func pressed_mais_forca() -> void:
	if personagem.forca < 4:
		personagem.forca += 1
	quantidade_forca.text = str(personagem.forca)

func pressed_menos_forca() -> void:
	if personagem.forca > 0:
		personagem.forca -= 1
	quantidade_forca.text = str(personagem.forca)
