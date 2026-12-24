extends Node

var inventory: Dictionary= {
	"wood" : 10,
	"stone": 5,
	"food": 3
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#pass # Replace with function body.
	
	inventory["wood"] = inventory.get("wood")+5
	print(inventory.get("wood",100))
	inventory["iron"]=inventory.get("iron",0)+4
	inventory["food"] = inventory.get("food")-2
	print(inventory.get("food"))
	
	if (inventory.has("sword")):
		print("épée")
	else: 
		print("aucune épeée")
	
	inventory.erase("stone")
	print(inventory.size())
	
	
	for object in inventory:
		print(object+" ",inventory[object])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
