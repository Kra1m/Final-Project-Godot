extends Area2D

var SPEED: float = 300.0
var damage_bullet: int = 13

var direction: Vector2 = Vector2.LEFT
var lifetime: float = 5.0

func _ready():
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	global_position += direction * SPEED * delta
	
	lifetime -= delta
	
	if lifetime <= 0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is FemPlayer:
		Killzone.apply_damage(body, damage_bullet)
		queue_free()
		
