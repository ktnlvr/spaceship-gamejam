extends XRController3D

var last_position: Vector3 = Vector3.ZERO
var d: Vector3 = Vector3.ZERO

func _ready() -> void:
	button_pressed.connect(press)

func press(name):
	print(name)
	if name == "trigger_click":
		_release_object()

func _process(dt: float) -> void:
	d = (global_position - last_position) / dt
	last_position = global_position

func _release_object():
	var children = get_children()
	if len(children) == 0:
		return
	var child = children[0]
	remove_child(child)
	get_tree().root.add_child(child)
	
	child.global_rotation = global_rotation
	child.global_position = global_position
	child.freeze = false
	child.linear_velocity = d
