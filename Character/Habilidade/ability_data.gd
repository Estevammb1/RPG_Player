class_name AbilityData

extends Resource

# Os dados de uma HABILIDADE (técnica, magia ou característica).
# Cada habilidade é um arquivo .tres preenchido no Inspector.
# Quem executa a habilidade é o AbilitySystem.


# Se a habilidade precisa de uma arma/equipamento para funcionar.
enum UsoEquipamento {
	NAO_USA,      # ignora o equipamento, mesmo se tiver um
	OPCIONAL,     # usa se tiver
	OBRIGATORIO   # não funciona sem equipamento
}


# De quanto em quanto tempo a habilidade pode ser usada.
enum Limite_de_ativacao {
	SEM_LIMITE,
	UMA_VEZ_POR_TURNO,
	UMA_VEZ_POR_COMBATE,
	UMA_VEZ_POR_DESCANSO_RAPIDO,
	UMA_VEZ_POR_DESCANSO_PROFUNDO
}

enum Categoria {
	TECNICA,
	MAGIA,
	CARACTERISTICA
}


# Que tipo de ação gasta para usar.
enum Ativacao {
	ACAO_PRINCIPAL,
	REACAO,
	LIVRE,
	PASSIVA   # sempre ativa, não precisa ser usada
}


@export_category("Rolagens")
# As fórmulas de dados que a habilidade rola (acerto, dano...).
@export var rolagens: Array[RollFormulaData] = []


@export_category("Identificação")

@export var id: StringName
@export var nome: String
@export_multiline var descricao: String
@export var icone: Texture2D

@export_category("Equipamento")
@export var uso_de_equipamento: UsoEquipamento = UsoEquipamento.NAO_USA

@export_category("Funcionamento")
@export var categoria: Categoria = Categoria.TECNICA
@export var ativacao: Ativacao = Ativacao.ACAO_PRINCIPAL
@export var limite_de_ativacao: Limite_de_ativacao = Limite_de_ativacao.SEM_LIMITE
# id do recurso que a habilidade gasta (ex.: &"stamina"). Vazio = não gasta nada.
# Precisa ser IGUAL ao id do RecursoDeClasseData.
@export var recurso_utilizado: StringName
# Quanto do recurso a habilidade gasta.
@export_range(0, 100, 1) var custo: int = 0

@export var exige_acerto: bool = false
@export var exige_dano: bool = false
