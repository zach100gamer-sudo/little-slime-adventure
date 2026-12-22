# : stuff
# : declaring type.
# : at end of if, elif, or else.
# : at end of func.

# or stuff.
# or checks if < statement or > statement is true.
# condition0 | condition1 | result,
# true       | true       | true,
# true       | false      | true,
# false      | true       | true,
# false      | false      | false.

# and stuff.
# and checks if both < and > are true,
# condition0 | condition1 | result,
# true       | true       | true,
# true       | false      | false,
# false      | true       | false,
# false      | false      | false.

# not stuff.
# not and ! are the same.
# not [true or false statement here],
# ![true or false statement here],
# not and ! make false>true and make true>false.

# =!><
# == equal to.
# != not equal to.
# >= greater than equal to.
# <= less than equal to.
# < less than
# > greater than.

# math stuff.
# + to add.
# - to subtract.
# / to divide.
# * to multiply.
# % to mod "modulate",
#	mod returns remainder of division, even = 0, odd = 1.

# var first.
# var name second. in snake_case, exception if constant, all CAPS.
# : third if declaring type.
# fourth IS type always spelt in PascalCase, with exception to int, float, bool, null.

# string stuff
# string or string name "[insert word]".

# . stuff
# using . acceses var data

# func stuff
# func always first with functions.
# func name second, all in snake_case.
# ( third.
# arguments if func has them fourth,
#	argument name First, : second, argument type third.
# ) always the fifth.
# -> always sixth.
# return type always seventh.
# : is always eighth

extends CharacterBody2D

class_name Player

var max_jump_count : int = 1
var jump_count : int = 0
var dead : bool = false
var death_timer : float = 0.0

@export var hurt_box : Area2D
@export var animator : AnimationPlayer
@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0

func _ready() -> void:
	animator.play("idle")
	check_upgrades()
	GameData.player = self

func _physics_process(delta: float) -> void:
	if dead:
		if visible:
			GameData.spawn_death(global_position, Color.LIME_GREEN)
		visible = false
		death_timer += delta
		if death_timer >= 1.0:
			dead = false
			visible = true
			death_timer = 0.0
			SceneManager.load_scene(GameData.current_level, GameData.player_pos)
		return
	# handle the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if animator.current_animation != "fall" and velocity.y >= 0:
			animator.play("fall")
		elif velocity.y < 0:
			animator.play("jump")
	else:
		jump_count = 0

	# Handle jump.
	if Input.is_action_just_pressed("jump") and jump_count < max_jump_count:
		jump_count += 1
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("walkleft", "walkright")
	if direction:
		velocity.x = direction * SPEED
		
		if animator.current_animation != "rev up" and is_on_floor() and animator.current_animation != "walk":
			animator.play("rev up")
		
		if direction < 0:
			$EmeraldSheet.flip_h = true
		elif direction > 0:
			$EmeraldSheet.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)

	move_and_slide()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fall" and is_on_floor():
		animator.play("splat")
	elif anim_name == "fall" and not is_on_floor():
		animator.play("fall")
	elif anim_name == "splat":
		animator.play("idle")
	elif anim_name == "walk" and (velocity.x >= 0.15 or velocity.x <= -0.15) and is_on_floor():
		animator.play("walk")
	elif anim_name == "rev up" and is_on_floor():
		animator.play("walk")
	else:
		animator.play("idle")
	
func check_upgrades():
	if GameData.skills["double jump"]:
		max_jump_count = 2

func _on_hurt_box_area_entered(area: Area2D) -> void:
	if area.global_position.y <= hurt_box.global_position.y and area.is_in_group("Hurt"):
		pass
