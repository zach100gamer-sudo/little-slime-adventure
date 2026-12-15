extends Node2D

@export var zone: String
@export var player_pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("Interactor"):
		GameData.player_pos = player_pos
		GameData.current_level = zone
		SceneManager.load_scene(zone, player_pos)
