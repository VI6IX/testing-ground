extends Node2D

@onready var player: CharacterBody2D = $".."
@onready var head: Sprite2D = %Head
@onready var body: Sprite2D = %Body
@onready var right_hand: Sprite2D = %RightHand
@onready var right_foot: Sprite2D = %RightFoot
@onready var left_foot: Sprite2D = %LeftFoot
@onready var left_hand: Sprite2D = %LeftHand

@export var right_hand_texture: Texture2D
@export var right_foot_texture: Texture2D
@export var left_hand_texture: Texture2D
@export var left_foot_texture: Texture2D

var body_parts = []
var last_direction: float
var global_mouse_position: Vector2

var facing_right: bool = true

@export var lean_speed: float = 0.5
@export var head_follow_speed: float = 0.5


func _ready() -> void:
	for child: Sprite2D in get_children():
		body_parts.append(child)

func _process(_delta: float) -> void:
	global_mouse_position = get_global_mouse_position()
	last_direction = Input.get_axis("left", "right")
	
	follow_cursor()
	switch_facing_direction()
	lean_toward_movement()

# Using this function as both a condition based on its return AND to flip the parts might cause issues
# you should ask about this in the server later
func facing_direction() -> String:
	if global_mouse_position.x > player.global_position.x:
		return "right"
	else:
		return "left"

func switch_facing_direction() -> void:
	if facing_direction() == "right":
		right_hand.texture = right_hand_texture
		right_foot.texture = right_foot_texture
		right_hand.z_index = 1
		right_foot.z_index = 1
		left_hand.texture = left_hand_texture
		left_foot.texture = left_foot_texture
		left_hand.z_index = -1
		left_hand.z_index = -1
		for part in body_parts:
			part.flip_h = false
	elif facing_direction() == "left":
		right_hand.texture = left_hand_texture
		right_foot.texture = left_foot_texture
		right_hand.z_index = -1
		right_foot.z_index = -1
		left_hand.texture = right_hand_texture
		left_foot.texture = right_foot_texture
		left_hand.z_index = 1
		left_hand.z_index = 1
		for part in body_parts:
			part.flip_h = true

func follow_cursor():
	var right_angle: float = PI / 3 # 1.04
	var left_angle: float =  2 * PI / 3 # 2.09
	
	if Global.is_object_inside_relative_angle(head.global_position, global_mouse_position,
	left_angle, right_angle) == true:
		head.rotation = lerp_angle(head.rotation, get_local_mouse_position().angle(), head_follow_speed)
		if facing_direction() == "right":
			head.flip_v = false
		elif facing_direction() == "left":
			head.flip_v = true

func lean_toward_movement() -> void:
	var final_rotation: float = 0.25
	if player.velocity.x > 0:
		var tween = create_tween()
		tween.tween_property(body, "rotation", final_rotation, lean_speed)
	elif player.velocity.x < 0:
		var tween = create_tween()
		tween.tween_property(body, "rotation", -final_rotation, lean_speed)
	else:
		var tween = create_tween()
		tween.tween_property(body, "rotation", 0, 0.2)
