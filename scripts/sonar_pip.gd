class_name SonarPip extends Node2D

var parent_2d: Node2D = null
var target_2d: Node2D = null
@export var radius = 250.
var color: Color = Color(1.,1.,1.,0.)
@onready var pip = $Sprite2D

# must be called after instantiation but before adding to tree
func init(parent: Node2D, target: Node2D, pip_color: Color) -> void:
	parent_2d = parent
	target_2d = target
	color = pip_color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pip.modulate = color
	pip.offset = Vector2(0,-radius)
	blip()
	
func blip() -> void:
	# blip in
	var tween_in = create_tween()
	tween_in.tween_property(pip, "modulate", color, 0.1)
	await tween_in.finished
	
	# fade out
	var tween_out = create_tween()
	tween_out.tween_property(pip, "modulate", Color(1.,1.,1.,0.), 0.9)

# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	look_at(target_2d.global_position)

	
	
