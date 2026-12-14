class_name AbaClasse
extends MarginContainer

# Aba "Classe" do criador de personagem.
# Cria um botão para cada classe e, ao clicar, mostra nome, descrição
# e habilidades dela. Avisa o criador pelo sinal classe_alterada.


# Emitido sempre que o jogador clica numa classe.
signal classe_alterada

@export var nome_classe: Label
@export var texto_descricao: Label
@export var lista_de_abilidades: Label
# Onde os botões das classes são colocados.
@export var lista_de_classes: VBoxContainer
# As classes que aparecem para escolher (arrastadas no Inspector).
@export var classes: Array[CharacterClassData]

# A classe que o jogador clicou por último (null se ainda não clicou).
var classe_atual_escolhida: CharacterClassData



# Cria um botão para cada classe da lista.
func _ready() -> void:
	for classe in classes:
		if classe == null:
			continue
		var bottao:= Button.new()
		bottao.text = classe.name_da_classe
		# bind(classe) faz o botão "lembrar" qual classe ele representa.
		bottao.pressed.connect(mostrar_descricao.bind(classe))
		lista_de_classes.add_child(bottao)

# Procura uma classe pelo nome. Devolve null se não achar.
# (No momento não é usada em lugar nenhum.)
func identificar_classe(nome_da_classe: String) -> CharacterClassData:
	for classe in classes:
		if classe.name_da_classe == nome_da_classe:
			return classe
	return null


# Chamada quando um botão de classe é clicado.
# Mostra os dados da classe, guarda a escolha e avisa quem estiver ouvindo.
func mostrar_descricao(classe: CharacterClassData) -> void:
	if classe != null:
		nome_classe.text = classe.name_da_classe
		texto_descricao.text = classe.descricao
		lista_de_abilidades.text = str(classe.abilities)
		# Monta o texto das habilidades: título (e "- Passiva") + descrição.
		var linhas := PackedStringArray()
		for habilidade in classe.abilities:
			if habilidade == null:
				continue
			var titulo := habilidade.nome
			if habilidade.ativacao == AbilityData.Ativacao.PASSIVA:
				titulo += " - Passiva"
			linhas.append(titulo + "\n" + habilidade.descricao)
		lista_de_abilidades.text = "\n\n".join(linhas)
		classe_atual_escolhida = classe

	else : push_error("Houve um erro na hora de identificar essa classe")
	classe_alterada.emit()


# Devolve a classe escolhida (null se nenhuma foi escolhida ainda).
func classe_escolhida() -> CharacterClassData:
	return classe_atual_escolhida
