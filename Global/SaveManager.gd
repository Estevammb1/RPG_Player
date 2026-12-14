extends Node

# Autoload (global): acessível de qualquer script como SaveManager.
# Salva e carrega fichas e imagens de personagens no disco.
# "user://" é uma pasta do próprio jogo no computador do jogador.

const PASTA_FICHAS := "user://characters"
const PASTA_IMAGEM_PERSONAGEM := "user://characters/images"

# Ao iniciar o jogo, cria as pastas se ainda não existirem.
func _ready() -> void:
	garantir_pasta(PASTA_FICHAS)
	garantir_pasta(PASTA_IMAGEM_PERSONAGEM)


## checa e garante que que a pasta de ficha existe
func garantir_pasta(caminho) -> void:
	if DirAccess.open(caminho) == null:
		var erro := DirAccess.make_dir_recursive_absolute(caminho)

		if erro != OK:
			push_error("Não foi possível criar a pasta referente ao caminho: ." + caminho)

# salva a imagem de um personagem em formato png com o id no nome para indentificar
# Devolve true se deu certo.
func salvar_imagem(ficha: CharacterDataResource, imagem: Image) -> bool:
	if ficha.id.is_empty():
		ficha.id =  gerar_id()
	var caminho := PASTA_IMAGEM_PERSONAGEM.path_join(ficha.id + ".png")
	var erro := imagem.save_png(caminho)
	if erro != OK:
		push_error("Nao foi possivel carregar a imagem com o caminho: " + caminho)
		return false
	ficha.caminho_da_imagem = caminho
	return true


## Salvar Fichas
## Salva a ficha como <id>.tres. Gera um id se ela ainda não tiver.
## Devolve true se deu certo.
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
# Formato: <horário atual>_<número aleatório>, para nunca repetir.
func gerar_id() -> String:
	return str(Time.get_unix_time_from_system()) + "_" + str(randf_range(0, 999999))


## carrega as fichas dentro da pasta
## Lê todos os arquivos .tres da pasta e devolve a lista de fichas.
func carregar_fichas() -> Array[CharacterDataResource]:
	var fichas: Array[CharacterDataResource] = []
	var pasta := DirAccess.open(PASTA_FICHAS)

	if pasta == null:
		push_error("Não foi possível abrir a pasta de fichas.")
		return fichas

	for nome_arquivo in pasta.get_files():
		# Pula arquivos que não são fichas.
		if nome_arquivo.get_extension() != "tres":
			continue

		var caminho := PASTA_FICHAS.path_join(nome_arquivo)
		var ficha := ResourceLoader.load(caminho) as CharacterDataResource

		if ficha != null:
			fichas.append(ficha)

	return fichas
