class_name ModificadorData
extends Resource

# Um bônus (ou penalidade) FIXO que um equipamento dá ao personagem.
# Ex.: armadura com +1 de Força, bota pesada com -1 de Movimento.
# É sempre automático: o GerenciadorDeEquipamento soma sozinho.
# Efeitos situacionais ("+2 contra mortos-vivos") NÃO são modificadores:
# ficam como texto em EquipmentData.efeito_situacional.


# O que o modificador afeta.
# Atenção: os 7 primeiros também existem em RollComponentData.Atributo.
# Se criar um atributo novo, coloque nos dois enums.
enum Alvo {
	NENHUM,  # padrão: um modificador esquecido não afeta nada
	FORCA,
	AGILIDADE,
	VIGOR,
	INTELIGENCIA,
	CARISMA,
	INSTINTO,
	FORCA_DE_VONTADE,
	ESQUIVA,
	DEFESA,
	ACERTO,
	DANO,
	VIDA_MAXIMA,
	MOVIMENTO,
}

@export var alvo: Alvo = Alvo.NENHUM
# Quanto soma. Pode ser negativo (penalidade).
@export_range(-100, 100, 1) var valor: int = 0
# Texto opcional mostrado ao jogador (ex.: "Couro reforçado").
# Se vazio, a tela pode montar o texto a partir de alvo e valor.
@export var descricao: String = ""
