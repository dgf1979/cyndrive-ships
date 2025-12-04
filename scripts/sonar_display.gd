extends ColorRect

func set_display_visibility(yesno):
	set_visible(yesno)

func set_display_rotation(rot): 
	get_material().set_shader_parameter("angle", rot)

func erase_node(node):
	node.queue_free()
