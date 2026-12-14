class_name CharacterClassData
extends Resource

# Os dados de uma CLASSE (Cavaleiro, Guerreiro, Ladino, Feiticeiro).
# Cada classe é um arquivo .tres preenchido no Inspector.


# Nome mostrado na tela (no botão e no título da aba Classe).
@export var name_da_classe: String = ""
@export var descricao: String = ""
# Vida que a classe soma na fórmula: PV = 3 × Vigor + vida_base.
@export var vida_base: int
@export var pontos_de_perecia: int
# Habilidades que a classe tem desde o começo.
@export var abilities: Array[AbilityData]
# Recursos da classe (Stamina, Ímpeto...). Copiados para a ficha na criação.
@export var recursos: Array[RecursoDeClasseData] = []
