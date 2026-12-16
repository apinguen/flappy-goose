extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer

signal kill_icicle

func _ready() -> void:
	animated_sprite_2d.play()
	timer.start()
	
func _physics_process(delta: float) -> void:
	position.x += 10
	if (timer.is_stopped()):
		queue_free()
	
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	print(body.name)
	if (body.name == "TopIcicle"):
		body.get_parent().top_present = false
		body.queue_free()
		queue_free()

	if (body.name == "BottomIcicle"):
		body.get_parent().bottom_present = false
		body.queue_free()
		queue_free()
		
