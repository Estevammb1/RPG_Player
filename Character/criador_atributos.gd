class_name AbaAtributos
extends VBoxContainer

# Aba "Atributos" do criador de personagem.
# O jogador distribui pontos nos 7 atributos com os botões - e +.
# Avisa o criador pelo sinal atributos_alterados.


# Emitido sempre que algum atributo muda (para o painel de status atualizar).
signal atributos_alterados

const PONTOS_INICIAIS := 6   # pontos para distribuir
const ATRIBUTO_MINIMO := 1   # todo atributo começa aqui
const ATRIBUTO_MAXIMO := 4
const COLUNAS := 4           # cada linha do Grid tem: Nome, -, Valor, +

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

# A ficha que está sendo montada (vem do criador em configurar()).
var ficha_em_edicao: CharacterDataResource
var pontos_restantes: int = PONTOS_INICIAIS

# Referências aos nós de cada linha, na mesma ordem de ATRIBUTOS.
var _botoes_menos: Array[Button] = []
var _labels_valores: Array[Label] = []
var _botoes_mais: Array[Button] = []


# Encontra os botões e labels de cada linha do Grid e conecta os botões.
func _ready() -> void:
	for indice in range(ATRIBUTOS.size()):
		# Primeiro filho da linha. Ex.: linha 2 começa no filho 2 × 4 = 8.
		var inicio_da_linha := indice * COLUNAS
		var menos := grid_atributos.get_child(inicio_da_linha + 1) as Button
		var valor := grid_atributos.get_child(inicio_da_linha + 2) as Label
		var mais := grid_atributos.get_child(inicio_da_linha + 3) as Button

		_botoes_menos.append(menos)
		_labels_valores.append(valor)
		_botoes_mais.append(mais)

		# bind passa qual atributo e se é -1 ou +1.
		menos.pressed.connect(_alterar_atributo.bind(ATRIBUTOS[indice], -1))
		mais.pressed.connect(_alterar_atributo.bind(ATRIBUTOS[indice], 1))

		# Ficam desligados até receber uma ficha em configurar().
		menos.disabled = true
		mais.disabled = true


# Recebe a ficha que vai ser editada e desenha a tela.
func configurar(ficha: CharacterDataResource) -> void:
	ficha_em_edicao = ficha
	atributos_alterados.emit()
	_atualizar_tela()


# Soma ou subtrai 1 de um atributo, respeitando mínimo, máximo e pontos.
func _alterar_atributo(atributo: StringName, variacao: int) -> void:
	# get/set leem e escrevem uma propriedade da ficha pelo nome.
	var valor_atual := int(ficha_em_edicao.get(atributo))
	var novo_valor := valor_atual + variacao

	if novo_valor < ATRIBUTO_MINIMO or novo_valor > ATRIBUTO_MAXIMO:
		return
	if variacao > 0 and pontos_restantes <= 0:
		return

	ficha_em_edicao.set(atributo, novo_valor)
	_atualizar_tela()


# Recalcula os pontos restantes e atualiza textos e botões.
func _atualizar_tela() -> void:
	# Pontos gastos = quanto cada atributo está acima do mínimo.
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
		# "-" desliga no mínimo; "+" desliga no máximo ou sem pontos.
		_botoes_menos[indice].disabled = valor <= ATRIBUTO_MINIMO
		_botoes_mais[indice].disabled = (
			valor >= ATRIBUTO_MAXIMO or pontos_restantes <= 0
		)
	atributos_alterados.emit()
