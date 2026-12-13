@tool
extends EditorScript

# Testa as funções de RegrasPersonagem com a tabela de resultados esperados.
#
# Como rodar no Godot:
#   1. Abra este arquivo no editor de scripts do Godot
#   2. Menu Arquivo > Executar (ou Ctrl+Shift+X)
#   3. Veja o resultado na aba "Saída" (Output), lá embaixo


func _run() -> void:
	print("\n===== Testando RegrasPersonagem =====")
	var acertos := 0 
	var total := 0

	# Cada linha: [descrição, resultado da função, resultado esperado]
	var casos := [
		["Vida: Vigor 3, Cavaleiro (20)", RegrasPersonagem.calcular_vida_maxima(3, 20), 29],
		["Vida: Vigor 2, Feiticeiro (14)", RegrasPersonagem.calcular_vida_maxima(2, 14), 20],
		["Vida: Vigor 1, sem classe (0)", RegrasPersonagem.calcular_vida_maxima(1, 0), 3],
		["Movimento: Agilidade 4", RegrasPersonagem.calcular_movimento(4), 9],
		["Movimento: Agilidade 2", RegrasPersonagem.calcular_movimento(2), 7],
		["Esquiva: Agilidade 1", RegrasPersonagem.calcular_esquiva(1), 10],
		["Esquiva: Agilidade 2", RegrasPersonagem.calcular_esquiva(2), 11],
		["Esquiva: Agilidade 3", RegrasPersonagem.calcular_esquiva(3), 11],
		["Esquiva: Agilidade 4", RegrasPersonagem.calcular_esquiva(4), 12],
	]

	for caso in casos:
		var descricao: String = caso[0]
		var obtido: int = caso[1]
		var esperado: int = caso[2]
		total += 1
		if obtido == esperado:
			acertos += 1
			print("  OK    ", descricao, " = ", obtido)
		else:
			print("  ERRO  ", descricao, " -> deu ", obtido, ", esperado ", esperado)

	print("===== ", acertos, " de ", total, " corretos =====\n")
