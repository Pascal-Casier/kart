class_name VehicleCode extends VehicleBody3D

@export var torque: int = 2000
@export var max_RPM: int = 600
@export var turn_speed: float = 3.0
@export var turn_amount: float = 0.4
@export var wheel_traction_left: VehicleWheel3D
@export var wheel_traction_right: VehicleWheel3D
@export_group("camera")
@export var mouse_sensitivity: float = 0.1


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	var dir = Input.get_action_strength("move_forward") - Input.get_action_strength("move_back")
	var steering_dir = Input.get_action_strength("turn_left") - Input.get_action_strength("turn_right")
	
	var RPM_left = wheel_traction_left.get_rpm()
	var RPM_right = wheel_traction_right.get_rpm()
	var RPM = (RPM_left + RPM_right) / 2.0
	
	engine_force = dir * torque * (1.0 - RPM/max_RPM)
	steering = lerp(steering, steering_dir * turn_amount, turn_speed * delta)
	
	if dir == 0:
		brake = 3


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		%SpringArm3D.rotation_degrees.x -= event.relative.y * mouse_sensitivity
		%SpringArm3D.rotation_degrees.x = clamp(%SpringArm3D.rotation_degrees.x, -90.0, -15.0)
		
		%SpringArm3D.rotation_degrees.y -= event.relative.x * mouse_sensitivity
		%SpringArm3D.rotation_degrees.y = wrapf(%SpringArm3D.rotation_degrees.y, 0.0, 360.0)
