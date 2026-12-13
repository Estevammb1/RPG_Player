class_name PainelStatus
extends PanelContainer

# Painel que mostra os valores calculados do personagem (vida, esquiva, movimento).
#
# Ele NÃO sabe nada de botões ou abas: só recebe os dados em atualizar()
# e escreve nos Labels. Quem chama atualizar() é o CharacterCreator,
# sempre que algum atributo ou a classe mudar.


@export_category("Vida")
@export var label_vida_total: Label
@export var label_vida_vigor: Label
@export var label_vida_classe: Label

@export_category("Outros")
@export var label_esquiva: Label
@export var label_movimento: Label


# classe pode ser null: o jogador ainda não escolheu nenhuma.
func atualizar(ficha: CharacterDataResource, classe: CharacterClassData) -> void:
	var vida_base_da_classe: int
	if ficha == null:
		push_error("Ficha nao encontrada")
		return
	if classe == null:
		label_vida_classe.text = "_"
		vida_base_da_classe = 0
	else:
		label_vida_classe.text = str(classe.vida_base)
		vida_base_da_classe = classe.vida_base
	label_vida_vigor.text = str(ficha.vigor * RegrasPersonagem.VIDA_POR_VIGOR)
	label_vida_total.text = str(RegrasPersonagem.calcular_vida_maxima(ficha.vigor, vida_base_da_classe))
	label_esquiva.text = str(RegrasPersonagem.calcular_esquiva(ficha.agilidade))
	label_movimento.text = str(RegrasPersonagem.calcular_movimento(ficha.agilidade))
