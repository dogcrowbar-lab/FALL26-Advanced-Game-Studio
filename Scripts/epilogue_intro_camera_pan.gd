extends Camera2D
@export var player : Node2D
var time : float = 0.0
var endpos : Vector2 = Vector2(710, -300)
var playerendposx : float = 150.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _physics_process(delta: float) -> void:
	if time > 16.8 + 1.5:
		position = lerp(position, endpos, (time - 16.8 - 0.8)/5.0 )
		player.position.x = lerp(player.position.x, playerendposx, (time - 16.8 - 0.8)/5.0)
	time += delta
