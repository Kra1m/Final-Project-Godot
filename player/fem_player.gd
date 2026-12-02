extends CharacterBody2D
class_name FemPlayer

const SPEED = 200
var current_dir = "none"

@onready var health_bar: Control = $CanvasLayer/HealthBar
@onready var restart: Restart = $CanvasLayer/Restart
@onready var control: Control_of_options = $"../CanvasLayer/Control"


var show_health_bar = true
var can_move: bool = false

var no_hp: bool = false

signal shot_fired
var can_shoot: bool = false

func _ready() -> void:
	$AnimatedSprite2D.play("idle_front")

func _physics_process(delta: float) -> void:
	if can_move: 
		player_movements(delta)
	if no_hp:
		player_is_dead()

func player_is_dead():
	$AnimatedSprite2D.play("dead")
	can_move = false
	restart.visible = true
	control.visible = false

func _unhandled_key_input(event: InputEvent) -> void:
	if (event.is_action_pressed("interact")) and can_shoot:
		can_shoot = false
		var bullet = $Shooting.shoot()
		bullet.finished.connect(_on_bullet_finished)
		

func _on_bullet_finished():
	shot_fired.emit()

func player_movements(_delta):
	if Input.is_action_pressed("forward"):
		current_dir = "forward"
		play_animation(1)
		velocity.y = -SPEED 
		velocity.x = 0
	elif Input.is_action_pressed("down"):
		current_dir = "down"
		play_animation(1)
		velocity.y = SPEED 
		velocity.x = 0
	elif Input.is_action_pressed("right"):
		current_dir = "right"
		play_animation(1)
		velocity.x = SPEED 
		velocity.y = 0
	elif Input.is_action_pressed("left"):
		play_animation(1)
		current_dir = "left"
		velocity.x = -SPEED  
		velocity.y = 0
	else:
		play_animation(0)
		velocity.x = 0
		velocity.y = 0
	
	move_and_slide()
	
	
func play_animation(movements):
	var anim = $AnimatedSprite2D
	var dir = current_dir
	
	if dir == "right":
		if movements == 1:
			anim.play("walk_right")
		elif movements == 0:
			anim.play("idle_right")
	
	if dir == "left":
		if movements == 1:
			anim.play("walk_left")
		elif movements == 0:
			anim.play("idle_left")
	
	if dir == "down":
		if movements == 1:
			anim.play("walk_down")
		elif movements == 0:
			anim.play("idle_front")
	
	if dir == "forward":
		if movements == 1:
			anim.play("walk_up")
		elif movements == 0:
			anim.play("idle_back")
			
