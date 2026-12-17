extends CPUParticles2D

@export var particle_color : Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self_modulate = particle_color
	restart()

func _on_finished() -> void:
	queue_free()
