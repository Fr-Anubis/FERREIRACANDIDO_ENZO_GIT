extends CharacterBody2D
class_name Player


#---------------------------------------------------------------------------
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var speed = 300.0
@export var jump = -400.0



#Godot functions
#---------------------------------------------------------------------------
func _ready()->void:
	pass


func _physics_process(delta: float) -> void:

	# Gravity si false on fait redescendre le personnage
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump

	# Horizontal movement
	var direction := Input.get_axis("ui_left", "ui_right")

	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# call of functions
	#---------------------------------------------------------------------------
	move_and_slide()
	animation()
	flip_sprite()


# My functions
#---------------------------------------------------------------------------
func animation():
	
	if velocity == Vector2.ZERO && is_on_floor():
		animated_sprite_2d.play("idle")
	elif velocity.x != 0 && is_on_floor():
		animated_sprite_2d.play("walk")
	elif velocity.y != 0 && not is_on_floor():
		animated_sprite_2d.play("jump")

func flip_sprite():
	if velocity.x > 0:
		animated_sprite_2d.flip_h = false
	elif  velocity.x < 0:
		animated_sprite_2d.flip_h = true


	
