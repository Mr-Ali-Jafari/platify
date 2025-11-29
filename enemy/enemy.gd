extends CharacterBody2D

@export var gravity: float = 900.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

var is_dead: bool = false
var can_fall: bool = false
var death_audio: AudioStreamPlayer

func _ready():
	anim.play("idle")
	death_audio = AudioStreamPlayer.new()
	add_child(death_audio)
	death_audio.stream = load("res://coin/sound effect/coin.wav")  # Placeholder sound



func _physics_process(delta):
	if is_dead:
		if can_fall:
			velocity.y += gravity * delta
		move_and_slide()
		return

	# Enemy is static when alive
	velocity = Vector2.ZERO
	move_and_slide()  # For collision detection

	# --- تشخیص برخورد با پلیر ---
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var body = collision.get_collider()

		if body is CharacterBody2D and body.has_method("is_running"):
			if body.is_running():
				die()
				break

func die():
	if is_dead:
		return

	is_dead = true

	if collision_shape:
		collision_shape.set_deferred("disabled", true)

	anim.play("die")
	death_audio.play()

	await anim.animation_finished
	await get_tree().create_timer(0.5).timeout
	can_fall = true
