extends CharacterBody2D
class_name NpcEnemy

@onready var killing_zone: Killzone = $Killzone
@onready var text_bubble: Text_bubble = $CanvasLayer/TextBubble

const NPC_BULLET = preload("res://npc_enemy/npc_bullet.tscn")

var is_attacking: bool = false

var bullet_count : int = 5
var bullet_delay : float = 0.7

var hp: int = 100

func _ready() -> void:
	$Sprite2D.play("idle")
	killing_zone.damage = 10

var start_dialogue = false

func dialogue_active():
	if start_dialogue == true:
		text_bubble.start()
	print("npc stopped yapping")
	start_dialogue = false
	

func take_damage(amount: int) -> void:
	hp -= amount
	
	print("NPC received damage: ", amount)
	print("NPC remaining HP: ", hp)
	
	if hp <= 0:
		print("NPC defeated!")

func attack_sequence(player: FemPlayer):
	if is_attacking:
		return
		
	is_attacking = true
	
	print("Npc started attack")
	
	for i in range(bullet_count):
		var bullet = NPC_BULLET.instantiate()
		get_tree().current_scene.add_child(bullet)
		bullet.global_position = global_position + Vector2(-25, 0)
		bullet.direction = (player.global_position - bullet.global_position).normalized()
		
		print("Npc fired: ", i+1)
		
		await get_tree().create_timer(bullet_delay).timeout
	
	is_attacking = false
	
	print("Npc stopped to attack")
