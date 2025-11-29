extends CharacterBody2D

@export var walk_speed: float = 120.0
@export var run_speed: float = 210.0
@export var jump_force: float = -350.0
@export var gravity: float = 900.0
@export var death_y_limit: float = 500.0  # اگر از این Y پایین‌تر رفت، می‌میرد

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var idle_timer: float = 0.0
var is_dead: bool = false
var jump_audio: AudioStreamPlayer

func _ready():
	jump_audio = AudioStreamPlayer.new()
	add_child(jump_audio)
	jump_audio.stream = load("res://player/soundeffects/SFX_Jump_33.wav")

func _physics_process(delta):
	if is_dead:
		velocity.y += gravity * delta
		move_and_slide()
		return

	# ---------------------------
	# 1) AFK Detection
	# ---------------------------
	var input_vector := Vector2(
		Input.get_action_strength("forward") - Input.get_action_strength("backward"),
		0
	)

	if input_vector == Vector2.ZERO:
		idle_timer += delta
	else:
		idle_timer = 0.0

	if idle_timer >= 5.0:
		anim.play("afk")
		return

	# ---------------------------
	# 2) Movement + Animations
	# ---------------------------
	velocity.y += gravity * delta

	var speed = walk_speed
	if Input.is_action_pressed("run"):  # خودت باید در InputMap بسازی
		speed = run_speed

	velocity.x = input_vector.x * speed

	# Animations
	if is_on_floor():
		if input_vector.x == 0:
			anim.play("idle")
		else:
			if speed == run_speed:
				anim.play("run")
			else:
				anim.play("walk")

		# Jump
		if Input.is_action_just_pressed("jump"):
			velocity.y = jump_force
			anim.play("jump")
			jump_audio.play()
	else:
		anim.play("jump")

	move_and_slide()

	# Flip سمت چپ/راست
	if input_vector.x != 0:
		anim.flip_h = input_vector.x < 0

	# ---------------------------
	# 3) Fall Death
	# ---------------------------
	if global_position.y > death_y_limit:
		die()

func is_running() -> bool:
	return anim.animation == "run"

func die():
	is_dead = true
	anim.play("die")
	velocity = Vector2.ZERO
	get_tree().change_scene_to_file("res://menu/control.tscn")
