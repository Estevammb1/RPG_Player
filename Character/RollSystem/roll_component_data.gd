class_name RollComponentData
extends Resource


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

@export var base_do_teste: bool = false

@export_range(0, 100, 1)
var quantidade_de_dados: int = 1

@export_range(2, 100, 1)
var faces_do_dado: int = 6


@export_category("Modificadores")

@export var atributo: Atributo = Atributo.NENHUM

@export_range(-100, 100, 1)
var modificador_fixo: int = 0


@export_category("Resultado")

@export var tipo_de_dano: TipoDano = TipoDano.NENHUM
