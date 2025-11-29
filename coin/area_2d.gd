extends Area2D
@onready var player_detector = $CollisionShape2D
@onready var collect_sound: AudioStreamPlayer2D = $CollectSound

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("player"):
		if collect_sound:
			# صدا رو از node جدا کن
			collect_sound.get_parent().remove_child(collect_sound)
			# به صحنه اضافه کن
			get_tree().root.add_child(collect_sound)
			# موقعیت رو تنظیم کن (اختیاری)
			collect_sound.global_position = global_position
			# صدا رو پخش کن
			collect_sound.play()
			# صدا خودش پاک بشه وقتی تموم شد
			collect_sound.bus = "Master"
		# سکه فوری حذف بشه
		queue_free()
