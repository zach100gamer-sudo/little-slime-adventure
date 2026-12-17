extends CharacterBody2D

@export var sprite : AnimatedSprite2D
@export var direction : int = 1 
@export var fRay : RayCast2D
@export var dRay : RayCast2D
@export var HurtBoxCollider : CollisionShape2D
@export var ColliderOffset : float = 0.1

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	velocity.x = direction * SPEED
	
	move_and_slide()
	
	if fRay.is_colliding() or not dRay.is_colliding():
		turn()

func turn() -> void:
	direction *= -1
	dRay.position *= -1
	fRay.target_position *= -1
	sprite.flip_h = direction < 0

func _on_hurt_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("Hurt"): 
		if area.global_position.y <= HurtBoxCollider.global_position.y and !GameData.player.is_on_floor():
			GameData.spawn_death(global_position, Color.BLACK)
			queue_free()
		else:
			GameData.player.dead = true
