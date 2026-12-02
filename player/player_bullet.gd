extends Area2D

signal finished

var SPEED: float = 500.0
var damage: int = 10

var direction: Vector2 = Vector2.RIGHT
var already_finished: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	$VisibleOnScreenNotifier2D.screen_exited.connect(_on_visible_on_screen_notifier_2d_screen_exited)
	
func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta

func _on_body_entered(body: Node2D) -> void:
	if body is NpcEnemy:
		body.take_damage(damage)
		finish()

func finish():
	if already_finished:
		return
	
	already_finished = true
	finished.emit()
	queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	finish()
