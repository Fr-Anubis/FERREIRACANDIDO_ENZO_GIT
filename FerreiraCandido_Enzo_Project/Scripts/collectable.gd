extends Area2D

#---------------------------------------------------------------------------
@onready var level_1: Node2D = $".."
signal addValue


#Godot functions
#---------------------------------------------------------------------------
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#body_entered connect et emet en meme temps
	body_entered.connect(contact)
 	#addValue.connect(level_1.add_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#My functions
#---------------------------------------------------------------------------

# Vérifie que le type de scène qui rentre dans la collision soit un player sans ça il ne fera rien
func contact(body:  Node2D)->void:
	if body is Player:
		print("touché")
		addValue.emit()
		queue_free()
