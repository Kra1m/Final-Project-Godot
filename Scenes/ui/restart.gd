extends Control
class_name Restart

@onready var player: FemPlayer = $"../.."
@export var battle: Node2D


func _ready() -> void:
	visible = false
	

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
