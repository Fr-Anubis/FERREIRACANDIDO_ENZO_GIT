extends Node2D
#---------------------------------------------------------------------------
var score:int = 0
var current_state: Etat =  Etat.MENU
signal new_score(new_score:int)

# il faut ajouter le hud pour qu'il soit connecté avec les signaux
@onready var hud: CanvasLayer = $Hud

# Gère les états de mon jeu 
enum Etat{
	MENU,
	PLAY,
	GAME_OVER
}
#Godot functions
#---------------------------------------------------------------------------
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_score.connect(hud.update_score)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
# My functions
#---------------------------------------------------------------------------
func add_score()->void:
	score+= 1
	if score == 3:
		print("Victoire !")
	new_score.emit(score)
