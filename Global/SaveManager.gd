extends Node

const PASTA_FICHAS := "user://characters"


func _ready() -> void:
	garantir_pasta()


## checa e garante que que a pasta de ficha existe
func garantir_pasta() -> void:
	if DirAccess.open(PASTA_FICHAS) == null:
		var erro := DirAccess.make_dir_recursive_absolute(PASTA_FICHAS)

		if erro != OK:
			push_error("Não foi possível criar a pasta de fichas.")

## Salvar Fichas
func salvar_ficha(ficha: CharacterDataResource) -> bool:
	if ficha.id.is_empty():
		ficha.id = gerar_id()

	var caminho := PASTA_FICHAS.path_join(ficha.id + ".tres")
	var erro := ResourceSaver.save(ficha, caminho)

	if erro != OK:
		push_error("Erro ao salvar ficha: " + caminho)
		return false

	return true


# gera o id das fichas
func gerar_id() -> String:
	return str(Time.get_unix_time_from_system()) + "_" + str(randf_range(0, 999999))


## carrega as fichas dentro da pasta
func carregar_fichas() -> Array[CharacterDataResource]:
	var fichas: Array[CharacterDataResource] = []
	var pasta := DirAccess.open(PASTA_FICHAS)

	if pasta == null:
		push_error("Não foi possível abrir a pasta de fichas.")
		return fichas

	for nome_arquivo in pasta.get_files():
		if nome_arquivo.get_extension() != "tres":
			continue

		var caminho := PASTA_FICHAS.path_join(nome_arquivo)
		var ficha := ResourceLoader.load(caminho) as CharacterDataResource

		if ficha != null:
			fichas.append(ficha)

	return fichas
