class_name RegrasUI
extends RefCounted

# Ajudantes para montar textos da interface.
# Funções "static": chame direto, ex.: RegrasUI.colorir("5 de fogo", Color.ORANGE_RED)
#
# IMPORTANTE: as cores usam BBCode, que só funciona em RichTextLabel
# com "BBCode Enabled" ligado. Um Label comum mostra o código como texto.


# Devolve o texto pintado com a cor. Ex.: colorir("Fogo", Color.RED)
# -> "[color=#ff0000]Fogo[/color]"
static func colorir(texto: String, cor: Color) -> String:
	return "[color=#%s]%s[/color]" % [cor.to_html(false), texto]
