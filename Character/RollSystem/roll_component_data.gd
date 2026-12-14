class_name RollComponentData
extends Resource

# Um PEDAÇO de uma rolagem. Ex.: "2d6 + Força + 1, cortante".
# Várias peças juntas formam uma RollFormulaData.


# Qual atributo do personagem é somado ao resultado dos dados.
enum Atributo {
	NENHUM,
	FORCA,
	AGILIDADE,
	VIGOR,
	INTELIGENCIA,
	CARISMA,
	INSTINTO,
	FORCA_DE_VONTADE
}


enum TipoDano {
	NENHUM,
	CORTANTE,
	PERFURANTE,
	CONTUNDENTE,
	FOGO,
	GELO,
	ELETRICO,
	QUIMICO,
	SONICO,
	FORCA,
	RADIANTE,
	TREVAS
}

@export_category("Dados")

# Marca o dado principal do teste: é nele que entram vantagem/desvantagem.
@export var base_do_teste: bool = false

# Quantos dados rolar (o "2" de 2d6).
@export_range(0, 100, 1)
var quantidade_de_dados: int = 1

# Quantas faces cada dado tem (o "6" de 2d6).
@export_range(2, 100, 1)
var faces_do_dado: int = 6


@export_category("Modificadores")

@export var atributo: Atributo = Atributo.NENHUM

# Bônus (ou penalidade) fixo somado ao total.
@export_range(-100, 100, 1)
var modificador_fixo: int = 0


@export_category("Resultado")

@export var tipo_de_dano: TipoDano = TipoDano.NENHUM
