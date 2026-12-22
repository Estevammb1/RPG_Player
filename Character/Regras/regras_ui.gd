class_name RegrasUI
extends RefCounted

# Ajudantes para montar textos da interface.
# Todas as cores do jogo ficam AQUI: para mudar uma cor, mude só nesta tabela.
# Funções "static": chame direto, ex.: RegrasUI.colorir("5 de fogo", Color.ORANGE_RED)
#
# O RollSystem só entrega números. Quem transforma em texto colorido é a RegrasUI.
#
# IMPORTANTE: as cores usam BBCode, que só funciona em RichTextLabel
# com "BBCode Enabled" ligado. Um Label comum mostra o código como texto.


# Os tipos de texto que não são dano.
# (Os tipos de dano já existem em RollComponentData.TipoDano.)
enum TipoTexto {
	NORMAL,
	IMPORTANTE,
	REGRA,
	BONUS,
	PENALIDADE,
}

const CORES_DE_TEXTO: Dictionary = {
	TipoTexto.NORMAL: Color("e6e6e6"),      # branco suave
	TipoTexto.IMPORTANTE: Color("e8c96a"),  # dourado leve
	TipoTexto.REGRA: Color("b84a4a"),       # vermelho escuro
	TipoTexto.BONUS: Color("7ddb7d"),       # verde
	TipoTexto.PENALIDADE: Color("ff7a7a"),  # vermelho claro
}

const CORES_DE_DANO: Dictionary = {
	RollComponentData.TipoDano.NENHUM: Color("e6e6e6"),       # branco suave
	RollComponentData.TipoDano.CORTANTE: Color("c9d1d9"),     # prata
	RollComponentData.TipoDano.PERFURANTE: Color("93a8bf"),   # aço azulado
	RollComponentData.TipoDano.CONTUNDENTE: Color("c49a6c"),  # marrom claro
	RollComponentData.TipoDano.FOGO: Color("ff6b35"),         # vermelho alaranjado
	RollComponentData.TipoDano.GELO: Color("7fd8ff"),         # azul claro
	RollComponentData.TipoDano.ELETRICO: Color("ffe14d"),     # amarelo
	RollComponentData.TipoDano.QUIMICO: Color("a4e34a"),      # verde ácido
	RollComponentData.TipoDano.SONICO: Color("5fd3bc"),       # turquesa
	RollComponentData.TipoDano.FORCA: Color("e0304e"),        # vermelho sangue
	RollComponentData.TipoDano.RADIANTE: Color("fff2b0"),     # luz amarelada
	RollComponentData.TipoDano.TREVAS: Color("9a6fd0"),       # roxo
}


# Devolve o texto pintado com a cor. Ex.: colorir("Fogo", Color.RED)
# -> "[color=#ff0000]Fogo[/color]"
static func colorir(texto: String, cor: Color) -> String:
	return "[color=#%s]%s[/color]" % [cor.to_html(false), texto]


# Pinta pelo tipo de texto. Ex.: colorir_texto("Atenção", TipoTexto.IMPORTANTE)
static func colorir_texto(texto: String, tipo: TipoTexto) -> String:
	return colorir(texto, CORES_DE_TEXTO[tipo])


# Pinta pelo tipo de dano. Ex.: colorir_dano("5 de fogo", TipoDano.FOGO)
static func colorir_dano(texto: String, tipo: RollComponentData.TipoDano) -> String:
	return colorir(texto, CORES_DE_DANO[tipo])


# Monta a linha de UM componente rolado.
# Recebe o dicionário devolvido por RollSystem.rolar_componente.
# Ex.: "Dados [4, 2] + Atributo 2 + Equipamento 1 + Fixo 1 = 10 FOGO"
static func descrever_componente(resultado: Dictionary) -> String:
	# TODO (você): montar o texto com os dados do dicionário.
	# Só mostre atributo, equipamento e fixo quando forem diferentes de 0.
	var partes_do_texto := PackedStringArray()
	var texto_total: String = ""
	if !resultado["resultados_dos_dados"].is_empty():
		partes_do_texto.append("Dados: " + str(resultado["resultados_dos_dados"]))
	if resultado["modificador_fixo"] != 0:
		partes_do_texto.append("Fixo: " + str(resultado["modificador_fixo"]))
	if resultado["valor_do_atributo_base"] != 0:
		partes_do_texto.append(str(resultado["atributo_nome"]).capitalize() + ": " + str(resultado["valor_do_atributo_base"]))
	if resultado["valor_do_atributo_bonus"] !=0:
		var bonus: int = resultado["valor_do_atributo_bonus"]
		if bonus < 0:
			partes_do_texto.append("Bonus: " + colorir_texto(str(resultado["valor_do_atributo_bonus"]), TipoTexto.PENALIDADE))
		else:
			partes_do_texto.append("Bonus: " + str(resultado["valor_do_atributo_bonus"]))
	texto_total = str(resultado["total"])
	if resultado["tipo_de_dano"] != RollComponentData.TipoDano.NENHUM:
		texto_total += " " + str(resultado["tipo_de_dano_nome"])
	return " + ".join(partes_do_texto) + " = " + colorir_dano(texto_total, resultado["tipo_de_dano"])


# Monta o texto de uma rolagem de DANO ou CURA: uma linha por componente,
# depois o total de cada tipo de dano e o total geral.
# Recebe o dicionário devolvido por RollSystem.rolar_formula.
static func descrever_formula(resultado: Dictionary) -> String:
	# TODO (você): usar descrever_componente em cada item de resultado["componentes"],
	# depois percorrer resultado["totais_por_tipo"].
	var descricao_dos_componentes:= PackedStringArray()
	descricao_dos_componentes.append(resultado["tipo_de_resultado_nome"].capitalize())
	for resultado_dos_componentes in resultado["componentes"]:
		descricao_dos_componentes.append(descrever_componente(resultado_dos_componentes))
	if resultado["tipo_de_resultado"] == RollFormulaData.TipoResultado.CURA:
		descricao_dos_componentes.append("Total: " + colorir_texto(str(resultado["total_geral"]), TipoTexto.BONUS))
	else:
		descricao_dos_componentes.append("Total: " + colorir_texto(str(resultado["total_geral"]), TipoTexto.IMPORTANTE))
	return "\n".join(descricao_dos_componentes)


# Monta o texto de um TESTE (acerto, agilidade...): o modo, os dados que
# valeram, o dado descartado (se houve vantagem/desvantagem) e o total.
# Recebe o dicionário devolvido por RollSystem.rolar_teste.
static func descrever_teste(resultado: Dictionary) -> String:
	# TODO (você): usar resultado["modo"], ["dados_mantidos"],
	# ["dado_descartado"] e ["total_geral"].
	# No modo NORMAL não existe dado descartado: não mostre essa parte.
	var descricao_dos_componentes:= PackedStringArray()
	descricao_dos_componentes.append(resultado["tipo_de_resultado_nome"].capitalize())
	descricao_dos_componentes.append("Modo: " + resultado["modo"].capitalize())
	
	for dados in resultado["resultados_das_rolagens"]:
		if dados["componente_base"]:
			var copia: Dictionary = dados.duplicate()
			copia["resultados_dos_dados"] = resultado["dados_mantidos"]
			descricao_dos_componentes.append("Base - "+ descrever_componente(copia))
		else:
			descricao_dos_componentes.append("Extra - " + descrever_componente(dados))
	if resultado["dado_descartado"] != 0:
		descricao_dos_componentes.append("Dado Base Descartado: " + str(resultado["dado_descartado"]))
	descricao_dos_componentes.append("Total: " + colorir_texto(str(resultado["total_geral"]), TipoTexto.IMPORTANTE))
	return "\n".join(descricao_dos_componentes)
