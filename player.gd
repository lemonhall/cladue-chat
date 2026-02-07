extends CharacterBody3D

# First-person player controller for village exploration.
# WASD to move, mouse to look, Shift to sprint, Space to jump, Esc to free mouse.
# F to climb/descend watchtowers.

const WALK_SPEED := 6.0
const SPRINT_SPEED := 12.0
const JUMP_VELOCITY := 5.0
const MOUSE_SENSITIVITY := 0.002
const GRAVITY := 15.0

const STEP_INTERVAL_WALK := 0.45
const STEP_INTERVAL_SPRINT := 0.28
const SAMPLE_RATE := 22050
const CLIMB_SPEED := 2.0

var _mouse_captured := true
var _step_timer := 0.0
var _rng := RandomNumberGenerator.new()
var _footstep_samples: Array[AudioStreamWAV] = []

var _near_watchtower: Node3D = null
var _is_on_watchtower := false
var _is_climbing := false
var _interact_label: Label = null
var _interact_container: CenterContainer = null
var _watchtowers: Array = []
const WATCHTOWER_INTERACT_DIST := 8.0
var _watchtower_search_attempts := 0

@onready var camera: Camera3D = $Camera3D
@onready var step_player: AudioStreamPlayer3D = $StepPlayer

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_rng.seed = 0
	_generate_footstep_samples()
	_create_interact_prompt()
	call_deferred("_find_watchtowers")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and _mouse_captured:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		camera.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		camera.rotation.x = clampf(camera.rotation.x, -PI / 2.0, PI / 2.0)
	if event is InputEventMouseButton:
		if event.pressed and not _mouse_captured:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			_mouse_captured = true
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		_mouse_captured = false
	if event.is_action_pressed("interact") and not _is_climbing:
		_try_watchtower_interact()

func _physics_process(delta: float) -> void:
	if _is_climbing:
		return
	# Gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Movement
	var speed := SPRINT_SPEED if Input.is_action_pressed("sprint") else WALK_SPEED
	var input_dir := Vector2.ZERO
	input_dir.x = Input.get_axis("move_left", "move_right")
	input_dir.y = Input.get_axis("move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed * 5.0 * delta)
		velocity.z = move_toward(velocity.z, 0, speed * 5.0 * delta)
	move_and_slide()
	# Footstep sounds
	_update_footsteps(delta, speed)
	# Watchtower proximity check
	_check_watchtower_proximity()

func _update_footsteps(delta: float, speed: float) -> void:
	var horizontal_vel := Vector2(velocity.x, velocity.z).length()
	if is_on_floor() and horizontal_vel > 1.0:
		var interval := STEP_INTERVAL_SPRINT if speed > WALK_SPEED else STEP_INTERVAL_WALK
		_step_timer += delta
		if _step_timer >= interval:
			_step_timer -= interval
			_play_footstep()
	else:
		_step_timer = 0.0

func _play_footstep() -> void:
	if _footstep_samples.is_empty():
		return
	var idx := _rng.randi_range(0, _footstep_samples.size() - 1)
	step_player.stream = _footstep_samples[idx]
	step_player.pitch_scale = _rng.randf_range(0.85, 1.15)
	step_player.play()

func _generate_footstep_samples() -> void:
	# Generate several short noise-burst samples that sound like footsteps on dirt/gravel.
	for s in range(4):
		var duration := _rng.randf_range(0.06, 0.10)
		var num_frames := int(duration * SAMPLE_RATE)
		var data := PackedByteArray()
		data.resize(num_frames * 2)  # 16-bit mono
		for i in range(num_frames):
			var t := float(i) / float(num_frames)
			# Envelope: sharp attack, quick decay
			var env := 1.0 - t
			env = env * env  # quadratic falloff
			# Noise source
			var noise_val := _rng.randf_range(-1.0, 1.0)
			# Low-frequency thump mixed with noise
			var thump := sin(t * TAU * _rng.randf_range(60.0, 120.0)) * (1.0 - t * 3.0)
			thump = maxf(thump, 0.0)
			var sample_f := (noise_val * 0.5 + thump * 0.5) * env * 0.7
			var sample_i := clampi(int(sample_f * 32767.0), -32768, 32767)
			# Little-endian 16-bit
			data[i * 2] = sample_i & 0xFF
			data[i * 2 + 1] = (sample_i >> 8) & 0xFF
		var stream := AudioStreamWAV.new()
		stream.format = AudioStreamWAV.FORMAT_16_BITS
		stream.mix_rate = SAMPLE_RATE
		stream.stereo = false
		stream.data = data
		_footstep_samples.append(stream)

func _find_watchtowers() -> void:
	var nodes := get_tree().get_nodes_in_group("watchtowers")
	_watchtowers = []
	for n in nodes:
		if n is Node3D:
			_watchtowers.append(n)
	print("[Player] Found ", _watchtowers.size(), " watchtowers")
	if _watchtowers.is_empty() and _watchtower_search_attempts < 10:
		_watchtower_search_attempts += 1
		get_tree().create_timer(0.5).timeout.connect(_find_watchtowers)

func _create_interact_prompt() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "InteractUI"
	add_child(canvas)
	# Use a CenterContainer to reliably center the label at the bottom
	var container := CenterContainer.new()
	container.anchor_left = 0.0
	container.anchor_right = 1.0
	container.anchor_top = 1.0
	container.anchor_bottom = 1.0
	container.offset_top = -100
	container.offset_bottom = -40
	container.offset_left = 0
	container.offset_right = 0
	canvas.add_child(container)
	# Background panel for readability
	var panel := PanelContainer.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0, 0, 0, 0.6)
	style.corner_radius_top_left = 6
	style.corner_radius_top_right = 6
	style.corner_radius_bottom_left = 6
	style.corner_radius_bottom_right = 6
	style.content_margin_left = 20
	style.content_margin_right = 20
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	panel.add_theme_stylebox_override("panel", style)
	container.add_child(panel)
	_interact_label = Label.new()
	_interact_label.text = "[F] Climb Watchtower"
	_interact_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_interact_label.add_theme_font_size_override("font_size", 22)
	_interact_label.add_theme_color_override("font_color", Color(1, 1, 1))
	panel.add_child(_interact_label)
	container.visible = false
	_interact_container = container

func _check_watchtower_proximity() -> void:
	if _watchtowers.is_empty():
		return
	var my_pos := global_position
	var closest: Node3D = null
	var closest_dist := WATCHTOWER_INTERACT_DIST
	for tw in _watchtowers:
		if not is_instance_valid(tw):
			continue
		var tw_node: Node3D = tw as Node3D
		var tw_pos: Vector3 = tw_node.global_position
		var dist := Vector2(my_pos.x - tw_pos.x, my_pos.z - tw_pos.z).length()
		if dist < closest_dist:
			closest_dist = dist
			closest = tw
	if closest != _near_watchtower:
		_near_watchtower = closest
		if _interact_label and _interact_container:
			if _near_watchtower:
				_interact_label.text = "[F] Descend" if _is_on_watchtower else "[F] Climb Watchtower"
				_interact_container.visible = true
			else:
				_interact_container.visible = false

func _try_watchtower_interact() -> void:
	if _near_watchtower == null:
		return
	var tower := _near_watchtower
	var top_y: float = tower.get_meta("climb_top_y", 10.5)
	var bottom_y: float = tower.get_meta("climb_bottom_y", 1.0)
	var tower_pos := tower.global_position
	_is_climbing = true
	velocity = Vector3.ZERO
	if _interact_container:
		_interact_container.visible = false
	var tween := create_tween()
	if _is_on_watchtower:
		# Descend
		var target := Vector3(tower_pos.x, bottom_y, tower_pos.z)
		tween.tween_property(self, "global_position", target, CLIMB_SPEED)
		tween.tween_callback(_on_climb_finished.bind(false))
	else:
		# Climb
		var target := Vector3(tower_pos.x, top_y, tower_pos.z)
		tween.tween_property(self, "global_position", target, CLIMB_SPEED)
		tween.tween_callback(_on_climb_finished.bind(true))

func _on_climb_finished(now_on_top: bool) -> void:
	_is_climbing = false
	_is_on_watchtower = now_on_top
	if _near_watchtower and _interact_label and _interact_container:
		_interact_label.text = "[F] Descend" if _is_on_watchtower else "[F] Climb Watchtower"
		_interact_container.visible = true
