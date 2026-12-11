extends VBoxContainer


@export var personagem: CharacterDataResource
@onready var mais_forca: Button = $Forca/MaisForca
@onready var quantidade_forca: Label = $Forca/QuantidadeForca
@onready var menos_forca: Button = $Forca/MenosForca
var quantidade_forca_text: int


func _ready() -> void:
	mais_forca.connect("pressed", pressed_mais_forca)
	menos_forca.connect("pressed", pressed_menos_forca)


func pressed_mais_forca() -> void:
	if quantidade_forca_text < 4:
		quantidade_forca_text += 1
	quantidade_forca.text = str(quantidade_forca_text)

func pressed_menos_forca() -> void:
	if quantidade_forca_text > 0:
		quantidade_forca_text -= 1
	quantidade_forca.text = str(quantidade_forca_text)
