extends Control
class_name Control_of_options 

var battle_started: bool = true
var npc_turn: bool = false

@onready var player: FemPlayer = $"../../FemPlayer"
@onready var npc: NpcEnemy = $"../../npc_enemy"


func _ready() -> void:
	#visible = false
	player.shot_fired.connect(_on_player_shot_fired)
	
	player.can_move = false
	player.can_shoot = false


func _process(delta: float) -> void:
	if battle_started == true:
		pass
		

func _on_fight_button_pressed() -> void:
	if npc_turn:
		return
	
	print("fight button")
	
	player.can_move = true
	player.can_shoot = true
	visible = false
	


func _on_talk_button_pressed() -> void:
	if npc_turn:
		return
		
	print("talk button")
	visible = false
	
	player.can_move = false
	player.can_shoot = false
	
	npc.start_dialogue = true
	npc.dialogue_active()
	
	await npc.text_bubble.dialogue_finished
	
	await start_npc_turn()


func _on_runaway_button_pressed() -> void:
	print("run away button")
	
	

func _on_player_shot_fired() -> void:
	print("Player has fired!")
	
	player.can_move = true
	
	await start_npc_turn()


func start_npc_turn():
	if npc_turn:
		return
	
	npc_turn = true 
	player.can_move = true
	player.can_shoot = false
	
	await npc.attack_sequence(player)
	print("Npc attacked")
	
	visible = true
	
	npc_turn = false
	player.can_move = false
	print("Player chooses")
