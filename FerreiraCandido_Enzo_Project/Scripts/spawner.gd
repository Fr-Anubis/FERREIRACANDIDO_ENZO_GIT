extends Marker2D

#---------------------------------------------------------------------------
# tableau permettant de stocker les marker2D
var tableauPosition: Array
#variable permettant de récupérer le noeud parent
@onready var timer: Timer = $Timer
#rappel: ceci vient du drag and drop avec CTRL pour connecter
@onready var node_2d: Node2D = $Node2D
# permet de copier l'item comme dans une usine , quand on l'appelera il fera spawn 
# mon item1. la variable représente l'usine et quand j'ai besoin d un item je l'appel  
var collectable: PackedScene = preload("res://prefab/Item1.tscn")
var numberRandom: int = 0
var nombreActu:int = 0



#Godot functions
#---------------------------------------------------------------------------
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(spawnCollectible)
	#permet de récupérer tout les enfants du noeud parents et le met dans le tableau
	tableauPosition = node_2d.get_children()
	print(tableauPosition)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
#My functions
#---------------------------------------------------------------------------
func spawnCollectible()->void:
	#Condition pour limiter le nombre d'item a la fois
	if nombreActu < 3:
		numberRandom = randi_range(0,6)
		var item = collectable.instantiate()
		item.position = tableauPosition[numberRandom].position
		item.addValue.connect(get_parent().add_score)   #suite a une erreur car l'item crée n'est plus dans l'arborescence comme prévue 
		# j'ai du l'ajouter ici afin de garder le comportement prévue j'aurais pu l'anticiper avec le %
		add_child(item)
		nombreActu+=1
		print("item drop")

	
