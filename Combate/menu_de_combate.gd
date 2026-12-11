extends Control



@export var personagem: CharacterDataResource
@export var arma: EquipmentData
@export var abilidade: AbilityData
@export var formula_de_acerto: RollFormulaData
@onready var testar_acerto: Button = $TestarAcerto
@onready var causar_dano: Button = $CausarDano
@onready var errou: Button = $Errou


func _ready() -> void:
	testar_acerto.connect("pressed", testar_o_acerto)
	causar_dano.connect("pressed", causar_o_dano)
	errou.connect("pressed", errou_o_ataque)
	


func testar_o_acerto() -> void:
	if personagem == null or formula_de_acerto == null:
		push_warning("Preencha o personagem e a fórmula de acerto no Inspector.")
		return

	var resultado := RollSystem.rolar_teste(
		personagem, formula_de_acerto, formula_de_acerto.modo_teste
	)
	print("Total de acerto: ", resultado["total_geral"])
	_definir_ataque_pendente(true)

func causar_o_dano() -> void:
	if abilidade == null:
		push_warning("Preencha a habilidade no Inspector.")
		return

	var resultado := AbilitySystem.executar_habilidade(personagem, abilidade, arma)
	if resultado.is_empty():
		return

	print("Resultado do dano: ", resultado)
	_definir_ataque_pendente(false)

func errou_o_ataque() -> void:
	print("Ataque errou.")
	_definir_ataque_pendente(false)

func _definir_ataque_pendente(pendente: bool) -> void:
	testar_acerto.disabled = pendente
	causar_dano.disabled = not pendente
	errou.disabled = not pendente
