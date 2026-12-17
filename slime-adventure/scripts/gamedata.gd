# creates a dictionary that stores a string and bool.
extends Node

var gamemaster : Gamemaster
var camera : Camera2D
var player : Player
var player_pos : Vector2
var player_death_pos : Vector2 
var skills : Dictionary[String, bool] = {
	"absorb" : false,
	"strength" : false,
	"trap" : false,
	"double jump" : false,
}
var current_level : String
var coin_count : int = 0

const DEATH_PARTICLE_SCENE : PackedScene = preload("res://Prefabs/death_particles_2d.tscn")

func spawn_death(pos : Vector2, col : Color) -> void:
	var death_particle : CPUParticles2D = DEATH_PARTICLE_SCENE.instantiate()
	death_particle.global_position = pos
	death_particle.particle_color = col
	
	add_child(death_particle)
