class_name AbilityData

extends Resource


enum UsoEquipamento {
	NAO_USA,
	OPCIONAL,
	OBRIGATORIO
}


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


enum Ativacao {
	ACAO_PRINCIPAL,
	REACAO,
	LIVRE,
	PASSIVA
}


@export_category("Rolagens")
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
@export var recurso_utilizado: StringName
@export_range(0, 100, 1) var custo: int = 0

@export var exige_acerto: bool = false
@export var exige_dano: bool = false
