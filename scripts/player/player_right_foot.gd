extends Sprite2D

@onready var player: CharacterBody2D = $"../.."

@onready var raycast: RayCast2D = %RightFootRay
@export var default_target_position: Vector2 = Vector2(0, 25)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	raycast_to_ground()

func raycast_to_ground() -> void:
	var collision_point = raycast.get_collision_point()
	if raycast.is_colliding() and collision_point.distance_to(player.global_position) <= 10:
		raycast.target_position = raycast.to_local(raycast.get_collision_point())
		position = raycast.target_position
	else:
		raycast.target_position = default_target_position
