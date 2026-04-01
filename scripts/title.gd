extends Label

@onready var horizontal_timer: Timer = $HorizontalTimer
@onready var vertical_timer: Timer = $VerticalTimer

var rng = RandomNumberGenerator.new()
var horizontal_direction = 1;
var vertical_direction = -1;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	horizontal_timer.start()
	vertical_timer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += rng.randf_range(-50,200) * horizontal_direction * delta
	position.y += rng.randf_range(-50,200) * vertical_direction * delta

func _on_horizontal_timer_timeout() -> void:
	horizontal_direction = - horizontal_direction

func _on_vertical_timer_timeout() -> void:
	vertical_direction = - vertical_direction
