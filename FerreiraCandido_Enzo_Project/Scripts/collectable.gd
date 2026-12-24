extends Area2D

signal toucher
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(contact)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func contact(body:  Node2D)->void:
	if body is Player:
		print("touché")
		queue_free()
