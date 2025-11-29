extends Node

# Background Music Script
# Attach this script to a node in your main scene or make it an autoload

@onready var bg_player: AudioStreamPlayer

func _ready():
	# Create AudioStreamPlayer for background music
	bg_player = AudioStreamPlayer.new()
	add_child(bg_player)

	# Load background music (replace with your music file path)
	# bg_player.stream = load("res://path/to/your/background_music.ogg")

	# Set to loop if the stream supports it, or use a looping stream
	# bg_player.play()

	# For now, placeholder - uncomment and set the path when you have the music file
	pass

# You can add functions to start/stop music if needed
func play_music():
	if bg_player and bg_player.stream:
		bg_player.play()

func stop_music():
	if bg_player:
		bg_player.stop()
