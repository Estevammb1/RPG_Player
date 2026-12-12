extends MarginContainer

@export var nome_classe: Label
@export var texto_descricao: Label
@export var lista_de_abilidades: Label
@export var ladino: CharacterClassData
@export var lista_de_classes: VBoxContainer


@export var classes: Array[CharacterClassData]


const NOME_CLASSE: Array[StringName] = [
	&"Ladino",
	&"Guerreiro",
	&"Cavaleiro",
	&"Patrulheiro",
	&"Feiticeiro"
	
]


func _ready() -> void:
	for classe in classes:
		if classe == null:
			continue
		var bottao:= Button.new()
		bottao.text = classe.name_da_classe
		bottao.pressed.connect(mostrar_descricao.bind(classe))
		lista_de_classes.add_child(bottao)

func identificar_classe(nome_da_classe: String) -> CharacterClassData:
	for classe in classes:
		if classe.name_da_classe == nome_da_classe:
			return classe
	return null


func mostrar_descricao(classe: CharacterClassData) -> void:
	if classe != null:
		nome_classe.text = classe.name_da_classe
		texto_descricao.text = classe.descricao
		lista_de_abilidades.text = str(classe.abilities)
		var linhas := PackedStringArray()
		for habilidade in classe.abilities:
			if habilidade == null:
				continue
			var titulo := habilidade.nome
			if habilidade.ativacao == AbilityData.Ativacao.PASSIVA:
				titulo += " - Passiva"
			linhas.append(titulo + "\n" + habilidade.descricao)
		lista_de_abilidades.text = "\n\n".join(linhas)
	else : push_error("Houve um erro na hora de identificar essa classe")
