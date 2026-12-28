extends CharacterBody3D

@export var walk_speed: float = 4.2
@export var run_speed: float = 6.2
@export var jump_velocity: float = 4.5
@export var mouse_sensitivity: float = 0.003

var money: int = 150000
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var touch_move := Vector2.ZERO
var camera_yaw := 0.0

@onready var pivot: Node3D = $CameraPivot

func _ready() -> void:
    if OS.has_feature("mobile"):
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta

    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = jump_velocity

    var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if touch_move.length() > 0.12:
        input_dir = touch_move

    var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
    var speed := run_speed if Input.is_key_pressed(KEY_SHIFT) else walk_speed

    if direction:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
        var target_yaw := atan2(-direction.x, -direction.z)
        rotation.y = lerp_angle(rotation.y, target_yaw, delta * 8.0)
    else:
        velocity.x = move_toward(velocity.x, 0, walk_speed)
        velocity.z = move_toward(velocity.z, 0, walk_speed)

    move_and_slide()

func set_mobile_move(value: Vector2) -> void:
    touch_move = value
