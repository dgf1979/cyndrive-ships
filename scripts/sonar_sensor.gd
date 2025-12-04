extends RayCast2D

@export var rotation_speed = 0.005

var direct_control = false

func set_manual_rotation(rad):
	direct_control = true
	set_rotation(rad)

func _process(_delta):
	if !direct_control: set_rotation(get_rotation() + rotation_speed)
	$"../GUI/sonar_display".set_display_rotation(get_rotation())
	
func _physics_process(_delta):
	force_raycast_update()
	if is_colliding():
		$"../sonar_handler".handle_sonar_collision(get_collider())
