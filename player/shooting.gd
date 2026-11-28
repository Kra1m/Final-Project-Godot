extends Node2D

const player_bullet = preload("res://player/PlayerBullet.tscn")

func shoot() -> Area2D:
	var bullet = player_bullet.instantiate()
	
	get_tree().current_scene.add_child(bullet)
	
	bullet.global_position = global_position
	bullet.direction = Vector2.RIGHT
	
	return bullet
