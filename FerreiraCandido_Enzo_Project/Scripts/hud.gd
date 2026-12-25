extends CanvasLayer

#---------------------------------------------------------------------------
@onready var label_score: Label = $Control/LabelScore



#Godot functions
#---------------------------------------------------------------------------
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
#My functions
#---------------------------------------------------------------------------

func update_score(score:int)->void:
	label_score.text="Score : "+ str(score)
