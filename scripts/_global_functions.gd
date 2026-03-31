extends Node

func is_object_inside_relative_angle(origin: Vector2, target: Vector2, 
left_angle: float, right_angle: float) -> bool:
	var target_direction = (origin - target).normalized()
	var relative_angle = target_direction.angle()
	
	if -right_angle < relative_angle and relative_angle < right_angle:
		return true
	elif left_angle < relative_angle or relative_angle < -left_angle:
		return true
	else: 
		return false
