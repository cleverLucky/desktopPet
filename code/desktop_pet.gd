extends Node2D

@onready var animated_sprite = $AnimatedSprite2D
var float_speed = 2.0
var float_amplitude = 3.0
var base_y = 64.0
var time = 0.0
var is_click_playing = false

func _ready():
	get_window().always_on_top = true
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_TRANSPARENT, true)
	animated_sprite.animation_finished.connect(_on_animation_finished)

func _process(delta):
	time += delta
	var offset = sin(time * float_speed) * float_amplitude
	animated_sprite.position.y = base_y + offset

func _on_animation_finished():
	if is_click_playing:
		is_click_playing = false
		animated_sprite.play("idle")

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		DisplayServer.window_start_drag()
		if not is_click_playing:
			is_click_playing = true
			animated_sprite.play("click")
