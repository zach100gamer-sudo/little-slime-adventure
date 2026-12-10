extends Node

var prefix : String = "res://Scenes/"
var path : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void: 
	pass

func load_scene(path: String, pos: Vector2):
	print(get_child_count())
	if get_child_count() > 0:
		get_child(0).call_deferred("queue_free")
	if GameData.player:
		GameData.player.position = pos
	var scene = load(prefix + path)
	call_deferred("add_child", scene.instantiate()) 
	# add_child(scene.instantiate())
	self.path = path

	
