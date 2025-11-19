extends Node3D
class_name Overworld

@export var viewport_tex : TextureRect
@export var initial_area_scene : PackedScene
@export var next_area_scene : PackedScene
var current_area : Node3D

func _ready() -> void:
	change_area(initial_area_scene)

func clear_children():
	var children = get_children()
	for i in children:
		i.queue_free()

func fade_black():
	var t : Tween = get_tree().create_tween()
	t.tween_property(viewport_tex, "modulate", Color.BLACK, 1.0)
	return t.finished

func fade_white():
	var t : Tween = get_tree().create_tween()
	t.tween_property(viewport_tex, "modulate", Color.WHITE, 1.0)
	return t.finished

func change_area(new_area : PackedScene,fadeout : bool = true):
	if fadeout:
		await fade_black()
	clear_children()
	current_area = new_area.instantiate()
	add_child(current_area)
	var canvas_layer = CanvasLayer.new()
	current_area.add_child(canvas_layer)
	if fadeout:
		await fade_white()


func _process(delta : float):
	if Input.is_action_just_released("ui_accept"):
		change_area(next_area_scene)
