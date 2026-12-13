class_name AbaAtributos
extends VBoxContainer

signal atributos_alterados

const PONTOS_INICIAIS := 6
const ATRIBUTO_MINIMO := 1
const ATRIBUTO_MAXIMO := 4
const COLUNAS := 4

# Mesma ordem das linhas no GridContainer.
# Os nomes precisam bater com as propriedades do CharacterDataResource.
const ATRIBUTOS: Array[StringName] = [
	&"forca",
	&"agilidade",
	&"vigor",
	&"inteligencia",
	&"carisma",
	&"instinto",
	&"forca_de_vontade",
]

@export var grid_atributos: GridContainer
@export var label_pontos_restantes: Label

var ficha_em_edicao: CharacterDataResource
var pontos_restantes: int = PONTOS_INICIAIS

var _botoes_menos: Array[Button] = []
var _labels_valores: Array[Label] = []
var _botoes_mais: Array[Button] = []


func _ready() -> void:
	for indice in range(ATRIBUTOS.size()):
		var inicio_da_linha := indice * COLUNAS
		var menos := grid_atributos.get_child(inicio_da_linha + 1) as Button
		var valor := grid_atributos.get_child(inicio_da_linha + 2) as Label
		var mais := grid_atributos.get_child(inicio_da_linha + 3) as Button

		_botoes_menos.append(menos)
		_labels_valores.append(valor)
		_botoes_mais.append(mais)

		menos.pressed.connect(_alterar_atributo.bind(ATRIBUTOS[indice], -1))
		mais.pressed.connect(_alterar_atributo.bind(ATRIBUTOS[indice], 1))

		menos.disabled = true
		mais.disabled = true


func configurar(ficha: CharacterDataResource) -> void:
	ficha_em_edicao = ficha
	atributos_alterados.emit()
	_atualizar_tela()


func _alterar_atributo(atributo: StringName, variacao: int) -> void:
	var valor_atual := int(ficha_em_edicao.get(atributo))
	var novo_valor := valor_atual + variacao

	if novo_valor < ATRIBUTO_MINIMO or novo_valor > ATRIBUTO_MAXIMO:
		return
	if variacao > 0 and pontos_restantes <= 0:
		return

	ficha_em_edicao.set(atributo, novo_valor)
	_atualizar_tela()


func _atualizar_tela() -> void:
	var pontos_gastos := 0
	for atributo in ATRIBUTOS:
		pontos_gastos += int(ficha_em_edicao.get(atributo)) - ATRIBUTO_MINIMO

	pontos_restantes = PONTOS_INICIAIS - pontos_gastos
	label_pontos_restantes.text = "Pontos restantes: %d / %d" % [
		pontos_restantes, PONTOS_INICIAIS,
	]

	for indice in range(ATRIBUTOS.size()):
		var valor := int(ficha_em_edicao.get(ATRIBUTOS[indice]))
		_labels_valores[indice].text = str(valor)
		_botoes_menos[indice].disabled = valor <= ATRIBUTO_MINIMO
		_botoes_mais[indice].disabled = (
			valor >= ATRIBUTO_MAXIMO or pontos_restantes <= 0
		)
	atributos_alterados.emit()
