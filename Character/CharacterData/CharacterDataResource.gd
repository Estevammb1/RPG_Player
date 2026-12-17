class_name CharacterDataResource
extends Resource

# A FICHA de um personagem: guarda tudo o que é dele.
# É salva em arquivo (.tres) pelo SaveManager e carregada de volta depois.


@export_category("Character Info")
# Onde está salva a imagem do personagem (preenchido pelo SaveManager).
@export var caminho_da_imagem: String = ""
# Identificador único da ficha; também é o nome do arquivo salvo.
@export var id: String = ""
@export var nome: String
@export var nivel: int
@export var experiencia: int
# A classe escolhida (Cavaleiro, Guerreiro...). Define vida base e recursos.
@export var classe: CharacterClassData

@export_category("Character Numbers")
@export var vida_maxima: int
@export var vida_atual: int

@export_category("Character Resources")
# Chave = id do recurso (ex.: &"stamina"). Valor = quantidade.
# Ficam na ficha (e não só na classe) porque podem mudar por escolhas,
# como o Devoto de Vareth, que tem +1 de Fé máxima.
@export var recursos_maximos: Dictionary[StringName, int] = {}
@export var recursos_atuais: Dictionary[StringName, int] = {}

@export_category("Character Abilities")
# Os 7 atributos. Na criação, cada um começa em 1 e vai até 4.
@export var forca: int
@export var agilidade: int
@export var vigor: int
@export var inteligencia: int
@export var carisma: int
@export var instinto: int
@export var forca_de_vontade: int


# Copia os recursos da classe (Stamina, Ímpeto...) para os dicionários da ficha.
# O máximo vem do "maximo" e o valor atual começa no "valor_inicial".
func aplicar_recurso_da_classe(classe_escolhida: CharacterClassData) -> void:
	if classe_escolhida == null:
		return
	for recurso in classe_escolhida.recursos:
		recursos_maximos[recurso.id] = recurso.maximo
		recursos_atuais[recurso.id] = recurso.valor_inicial


func pode_gastar_recurso(id: StringName, quantidade: int) -> bool:
	if id.is_empty():
		return true
	if quantidade <= 0:
		return true
	if recursos_atuais.has(id) and recursos_atuais[id] >= quantidade:
		return true
	else: 
		print("Recurso insuficiente: " + id)
		return false

func gastar_recurso(id: StringName, quantidade: int) -> void:
	if id.is_empty():
		return
	if quantidade <= 0:
		return
	if pode_gastar_recurso(id, quantidade):
		recursos_atuais[id] -= quantidade
