class_name BaseBuilder
extends RefCounted

var ctx: VillageContext

func _init(context: VillageContext) -> void:
	ctx = context

func get_build_configs() -> Array:
	return []

func _make_mat(color: Color) -> StandardMaterial3D:
	return ctx.make_material(color)

func _try_place(zone: Rect2, w: float, d: float, margin: float = 2.0) -> Variant:
	return ctx.try_place_in_zone(zone, w, d, margin)

func _random_rotation() -> float:
	return ctx.rng.randf_range(0, 360)

func _build_simple_building(parent: Node3D, pos: Vector3, rot_y: float, w: float, h: float, d: float, wall_color: Color, roof_color: Color) -> Node3D:
	var building := Node3D.new()
	building.position = pos
	building.rotation_degrees.y = rot_y
	parent.add_child(building)
	# Walls
	var walls := CSGBox3D.new()
	walls.size = Vector3(w, h, d)
	walls.position = Vector3(0, h / 2.0, 0)
	walls.material = _make_mat(wall_color)
	walls.use_collision = true
	building.add_child(walls)
	# Prism roof
	var roof := CSGMesh3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(w + 0.4, h * 0.5, d + 0.4)
	roof.mesh = roof_mesh
	roof.position = Vector3(0, h + h * 0.25, 0)
	roof.material = _make_mat(roof_color)
	building.add_child(roof)
	# Door
	var door := CSGBox3D.new()
	door.size = Vector3(0.8, 1.4, 0.1)
	door.position = Vector3(0, 0.7, d / 2.0 + 0.05)
	door.material = _make_mat(VillageColors.DOOR)
	building.add_child(door)
	return building
