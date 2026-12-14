class_name RecursoDeClasseData
extends Resource

# "Molde" de um recurso que uma classe oferece (Stamina, Arcano, Ímpeto...).
# Fica dentro da CharacterClassData. Na criação do personagem, os valores
# daqui são copiados para a ficha, que guarda quanto o personagem tem.

enum Tipo {
	RESERVA,  # começa cheio, gasta em habilidades, recupera no descanso (Stamina, Arcano, Fé)
	ACUMULO,  # começa em 0, sobe lutando, gasta em habilidades (Ímpeto)
	MOEDA,    # sem máximo, o mestre concede, gasta fora do combate (Pontos de Feiticeiro)
}

# Nome usado pelo código. Precisa ser IGUAL ao "recurso_utilizado" das habilidades.
@export var id: StringName
# Nome mostrado na tela (pode ter acento).
@export var nome: String
@export var tipo: Tipo = Tipo.RESERVA
# 0 = sem limite (ex.: Moeda).
@export var maximo: int = 0
# Com quanto o personagem começa ao ser criado.
@export var valor_inicial: int = 0
