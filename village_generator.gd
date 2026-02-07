extends Node3D

# Low-Poly Village Generator
# Procedurally generates a village with 15+ buildings, trees, fences, roads, and ground.

var rng := RandomNumberGenerator.new()

# Color palette
const COLOR_WALL_LIGHT := Color(0.85, 0.78, 0.65)
const COLOR_WALL_DARK := Color(0.72, 0.62, 0.50)
const COLOR_WALL_WHITE := Color(0.92, 0.90, 0.85)
const COLOR_ROOF_RED := Color(0.7, 0.25, 0.2)
const COLOR_ROOF_BROWN := Color(0.5, 0.32, 0.18)
const COLOR_ROOF_DARK := Color(0.35, 0.22, 0.15)
const COLOR_WOOD := Color(0.45, 0.30, 0.15)
const COLOR_DOOR := Color(0.35, 0.22, 0.12)
const COLOR_GROUND := Color(0.35, 0.55, 0.25)
const COLOR_ROAD := Color(0.55, 0.45, 0.32)
const COLOR_TREE_TRUNK := Color(0.4, 0.28, 0.15)
const COLOR_TREE_LEAVES := Color(0.2, 0.55, 0.2)
const COLOR_TREE_DARK := Color(0.15, 0.42, 0.15)
const COLOR_FENCE := Color(0.5, 0.35, 0.2)
const COLOR_STONE := Color(0.6, 0.58, 0.55)
const COLOR_STONE_DARK := Color(0.45, 0.43, 0.40)
const COLOR_AWNING := Color(0.8, 0.3, 0.2)
const COLOR_AWNING2 := Color(0.2, 0.4, 0.7)
const COLOR_CHURCH := Color(0.88, 0.85, 0.80)
const COLOR_TOWER_ROOF := Color(0.3, 0.3, 0.35)

func _ready() -> void:
	rng.seed = 42
	_create_ground()
	_create_roads()
	_create_houses()
	_create_large_houses()
	_create_shops()
	_create_barn()
	_create_church()
	_create_well()
	_create_watchtower()
	_create_trees()
	_create_fences()
	_create_player()

func _make_material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.85
	return mat

# ---- Ground ----
func _create_ground() -> void:
	var ground := CSGBox3D.new()
	ground.name = "Ground"
	ground.size = Vector3(100, 0.2, 100)
	ground.position = Vector3(0, -0.1, 0)
	ground.material = _make_material(COLOR_GROUND)
	ground.use_collision = true
	add_child(ground)

# ---- Roads ----
func _create_roads() -> void:
	var roads_parent := Node3D.new()
	roads_parent.name = "Roads"
	add_child(roads_parent)
	# Main east-west road
	var road1 := CSGBox3D.new()
	road1.size = Vector3(70, 0.05, 4)
	road1.position = Vector3(0, 0.02, 0)
	road1.material = _make_material(COLOR_ROAD)
	roads_parent.add_child(road1)
	# Main north-south road
	var road2 := CSGBox3D.new()
	road2.size = Vector3(4, 0.05, 60)
	road2.position = Vector3(0, 0.02, 0)
	road2.material = _make_material(COLOR_ROAD)
	roads_parent.add_child(road2)
	# Side road
	var road3 := CSGBox3D.new()
	road3.size = Vector3(25, 0.05, 3)
	road3.position = Vector3(-8, 0.02, 15)
	road3.material = _make_material(COLOR_ROAD)
	roads_parent.add_child(road3)
	# Another side road
	var road4 := CSGBox3D.new()
	road4.size = Vector3(3, 0.05, 20)
	road4.position = Vector3(15, 0.02, -10)
	road4.material = _make_material(COLOR_ROAD)
	roads_parent.add_child(road4)

# ---- Helper: Simple house ----
func _build_house(parent: Node3D, pos: Vector3, rot_y: float, w: float, h: float, d: float, wall_color: Color, roof_color: Color) -> void:
	var house := Node3D.new()
	house.position = pos
	house.rotation_degrees.y = rot_y
	parent.add_child(house)
	# Walls
	var walls := CSGBox3D.new()
	walls.size = Vector3(w, h, d)
	walls.position = Vector3(0, h / 2.0, 0)
	walls.material = _make_material(wall_color)
	walls.use_collision = true
	house.add_child(walls)
	# Roof (prism using CSGPolygon3D)
	var roof := CSGMesh3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(w + 0.4, h * 0.5, d + 0.4)
	roof.mesh = roof_mesh
	roof.position = Vector3(0, h + h * 0.25, 0)
	roof.material = _make_material(roof_color)
	house.add_child(roof)
	# Door
	var door := CSGBox3D.new()
	door.size = Vector3(0.8, 1.4, 0.1)
	door.position = Vector3(0, 0.7, d / 2.0 + 0.05)
	door.material = _make_material(COLOR_DOOR)
	house.add_child(door)

# ---- Normal Houses x8 ----
func _create_houses() -> void:
	var houses_parent := Node3D.new()
	houses_parent.name = "Houses"
	add_child(houses_parent)
	var positions := [
		Vector3(-15, 0, -8), Vector3(-10, 0, -8), Vector3(-5, 0, -8),
		Vector3(8, 0, -8), Vector3(13, 0, -8),
		Vector3(-12, 0, 8), Vector3(-7, 0, 8), Vector3(5, 0, 8),
	]
	var rotations := [0.0, 10.0, -5.0, 180.0, 175.0, 180.0, 190.0, 180.0]
	var wall_colors := [COLOR_WALL_LIGHT, COLOR_WALL_DARK, COLOR_WALL_WHITE, COLOR_WALL_LIGHT, COLOR_WALL_DARK, COLOR_WALL_WHITE, COLOR_WALL_LIGHT, COLOR_WALL_DARK]
	var roof_colors := [COLOR_ROOF_RED, COLOR_ROOF_BROWN, COLOR_ROOF_RED, COLOR_ROOF_DARK, COLOR_ROOF_RED, COLOR_ROOF_BROWN, COLOR_ROOF_DARK, COLOR_ROOF_RED]
	for i in range(8):
		var w := rng.randf_range(3.0, 4.0)
		var h := rng.randf_range(2.5, 3.5)
		var d := rng.randf_range(3.5, 5.0)
		_build_house(houses_parent, positions[i], rotations[i], w, h, d, wall_colors[i], roof_colors[i])

# ---- Large Houses x3 ----
func _create_large_houses() -> void:
	var parent := Node3D.new()
	parent.name = "LargeHouses"
	add_child(parent)
	var positions := [Vector3(20, 0, -10), Vector3(22, 0, 8), Vector3(-20, 0, 12)]
	var rotations := [15.0, -10.0, 200.0]
	for i in range(3):
		var w := rng.randf_range(5.0, 6.5)
		var h := rng.randf_range(3.5, 4.5)
		var d := rng.randf_range(5.5, 7.0)
		_build_house(parent, positions[i], rotations[i], w, h, d, COLOR_WALL_WHITE, COLOR_ROOF_BROWN)
		# Add a chimney to large houses
		var chimney := CSGBox3D.new()
		chimney.size = Vector3(0.6, 1.5, 0.6)
		chimney.position = positions[i] + Vector3(w * 0.3, h + 1.0, 0)
		chimney.material = _make_material(COLOR_STONE_DARK)
		parent.add_child(chimney)

# ---- Shops x2 ----
func _create_shops() -> void:
	var parent := Node3D.new()
	parent.name = "Shops"
	add_child(parent)
	var shop_data := [
		{"pos": Vector3(5, 0, -15), "rot": 0.0, "awning": COLOR_AWNING},
		{"pos": Vector3(10, 0, -15), "rot": -5.0, "awning": COLOR_AWNING2},
	]
	for data in shop_data:
		var shop := Node3D.new()
		shop.position = data["pos"]
		shop.rotation_degrees.y = data["rot"]
		parent.add_child(shop)
		# Main body
		var body := CSGBox3D.new()
		body.size = Vector3(4.5, 3.0, 5.0)
		body.position = Vector3(0, 1.5, 0)
		body.material = _make_material(COLOR_WALL_LIGHT)
		body.use_collision = true
		shop.add_child(body)
		# Roof
		var roof := CSGMesh3D.new()
		var roof_mesh := PrismMesh.new()
		roof_mesh.size = Vector3(5.0, 1.5, 5.5)
		roof.mesh = roof_mesh
		roof.position = Vector3(0, 3.75, 0)
		roof.material = _make_material(COLOR_ROOF_BROWN)
		shop.add_child(roof)
		# Awning
		var awning := CSGBox3D.new()
		awning.size = Vector3(4.0, 0.1, 1.5)
		awning.position = Vector3(0, 2.5, 3.2)
		awning.material = _make_material(data["awning"])
		shop.add_child(awning)
		# Awning supports
		for sx in [-1.5, 1.5]:
			var pole := CSGCylinder3D.new()
			pole.radius = 0.05
			pole.height = 1.5
			pole.position = Vector3(sx, 1.8, 3.8)
			pole.material = _make_material(COLOR_WOOD)
			shop.add_child(pole)
		# Door
		var door := CSGBox3D.new()
		door.size = Vector3(1.0, 1.8, 0.1)
		door.position = Vector3(0, 0.9, 2.55)
		door.material = _make_material(COLOR_DOOR)
		shop.add_child(door)
		# Sign board
		var sign_board := CSGBox3D.new()
		sign_board.size = Vector3(1.5, 0.6, 0.08)
		sign_board.position = Vector3(0, 3.2, 2.55)
		sign_board.material = _make_material(COLOR_WOOD)
		shop.add_child(sign_board)

# ---- Barn x1 ----
func _create_barn() -> void:
	var barn := Node3D.new()
	barn.name = "Barn"
	barn.position = Vector3(-22, 0, -12)
	barn.rotation_degrees.y = 30.0
	add_child(barn)
	# Main body
	var body := CSGBox3D.new()
	body.size = Vector3(8.0, 4.0, 6.0)
	body.position = Vector3(0, 2.0, 0)
	body.material = _make_material(COLOR_ROOF_BROWN)
	body.use_collision = true
	barn.add_child(body)
	# Roof
	var roof := CSGMesh3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(9.0, 2.5, 7.0)
	roof.mesh = roof_mesh
	roof.position = Vector3(0, 5.25, 0)
	roof.material = _make_material(COLOR_ROOF_DARK)
	barn.add_child(roof)
	# Large door
	var door := CSGBox3D.new()
	door.size = Vector3(2.5, 3.0, 0.1)
	door.position = Vector3(0, 1.5, 3.05)
	door.material = _make_material(COLOR_DOOR)
	barn.add_child(door)

# ---- Church x1 ----
func _create_church() -> void:
	var church := Node3D.new()
	church.name = "Church"
	church.position = Vector3(0, 0, -20)
	add_child(church)
	# Main hall
	var hall := CSGBox3D.new()
	hall.size = Vector3(6.0, 5.0, 10.0)
	hall.position = Vector3(0, 2.5, 0)
	hall.material = _make_material(COLOR_CHURCH)
	hall.use_collision = true
	church.add_child(hall)
	# Hall roof
	var hall_roof := CSGMesh3D.new()
	var hall_roof_mesh := PrismMesh.new()
	hall_roof_mesh.size = Vector3(7.0, 2.5, 11.0)
	hall_roof.mesh = hall_roof_mesh
	hall_roof.position = Vector3(0, 6.25, 0)
	hall_roof.material = _make_material(COLOR_ROOF_DARK)
	church.add_child(hall_roof)
	# Tower base
	var tower := CSGBox3D.new()
	tower.size = Vector3(3.0, 10.0, 3.0)
	tower.position = Vector3(0, 5.0, -5.5)
	tower.material = _make_material(COLOR_CHURCH)
	tower.use_collision = true
	church.add_child(tower)
	# Tower roof (pyramid)
	var tower_roof := CSGMesh3D.new()
	var tower_roof_mesh := PrismMesh.new()
	tower_roof_mesh.size = Vector3(3.5, 3.0, 3.5)
	tower_roof.mesh = tower_roof_mesh
	tower_roof.position = Vector3(0, 11.5, -5.5)
	tower_roof.material = _make_material(COLOR_TOWER_ROOF)
	church.add_child(tower_roof)
	# Door
	var door := CSGBox3D.new()
	door.size = Vector3(1.2, 2.2, 0.1)
	door.position = Vector3(0, 1.1, 5.05)
	door.material = _make_material(COLOR_DOOR)
	church.add_child(door)

# ---- Well x1 ----
func _create_well() -> void:
	var well := Node3D.new()
	well.name = "Well"
	well.position = Vector3(2, 0, 3)
	add_child(well)
	# Stone base (cylinder)
	var base := CSGCylinder3D.new()
	base.radius = 1.0
	base.height = 1.0
	base.sides = 8
	base.position = Vector3(0, 0.5, 0)
	base.material = _make_material(COLOR_STONE)
	base.use_collision = true
	well.add_child(base)
	# Inner hole (subtract)
	var hole := CSGCylinder3D.new()
	hole.radius = 0.7
	hole.height = 1.1
	hole.sides = 8
	hole.position = Vector3(0, 0.5, 0)
	hole.operation = CSGShape3D.OPERATION_SUBTRACTION
	hole.material = _make_material(COLOR_STONE_DARK)
	base.add_child(hole)
	# Support posts
	for sx in [-0.7, 0.7]:
		var post := CSGBox3D.new()
		post.size = Vector3(0.12, 2.0, 0.12)
		post.position = Vector3(sx, 1.5, 0)
		post.material = _make_material(COLOR_WOOD)
		well.add_child(post)
	# Crossbar
	var bar := CSGBox3D.new()
	bar.size = Vector3(1.6, 0.1, 0.1)
	bar.position = Vector3(0, 2.5, 0)
	bar.material = _make_material(COLOR_WOOD)
	well.add_child(bar)
	# Small roof
	var roof := CSGMesh3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(2.0, 0.6, 1.5)
	roof.mesh = roof_mesh
	roof.position = Vector3(0, 2.8, 0)
	roof.material = _make_material(COLOR_ROOF_BROWN)
	well.add_child(roof)

# ---- Watchtower x1 ----
func _create_watchtower() -> void:
	var tower := Node3D.new()
	tower.name = "Watchtower"
	tower.position = Vector3(28, 0, 0)
	add_child(tower)
	# Base platform
	var base := CSGBox3D.new()
	base.size = Vector3(4.0, 0.5, 4.0)
	base.position = Vector3(0, 0.25, 0)
	base.material = _make_material(COLOR_STONE)
	tower.add_child(base)
	# Four corner posts
	for x in [-1.5, 1.5]:
		for z in [-1.5, 1.5]:
			var post := CSGBox3D.new()
			post.size = Vector3(0.4, 12.0, 0.4)
			post.position = Vector3(x, 6.0, z)
			post.material = _make_material(COLOR_WOOD)
			tower.add_child(post)
	# Platform at top
	var platform := CSGBox3D.new()
	platform.size = Vector3(4.5, 0.3, 4.5)
	platform.position = Vector3(0, 10.0, 0)
	platform.material = _make_material(COLOR_WOOD)
	tower.add_child(platform)
	# Railing
	for side in [
		{"s": Vector3(4.5, 1.0, 0.15), "p": Vector3(0, 10.65, 2.2)},
		{"s": Vector3(4.5, 1.0, 0.15), "p": Vector3(0, 10.65, -2.2)},
		{"s": Vector3(0.15, 1.0, 4.5), "p": Vector3(2.2, 10.65, 0)},
		{"s": Vector3(0.15, 1.0, 4.5), "p": Vector3(-2.2, 10.65, 0)},
	]:
		var rail := CSGBox3D.new()
		rail.size = side["s"]
		rail.position = side["p"]
		rail.material = _make_material(COLOR_WOOD)
		tower.add_child(rail)
	# Pointed roof
	var roof := CSGMesh3D.new()
	var roof_mesh := PrismMesh.new()
	roof_mesh.size = Vector3(5.0, 2.5, 5.0)
	roof.mesh = roof_mesh
	roof.position = Vector3(0, 12.4, 0)
	roof.material = _make_material(COLOR_ROOF_DARK)
	tower.add_child(roof)
	# Cross braces (middle platform)
	var mid_platform := CSGBox3D.new()
	mid_platform.size = Vector3(3.8, 0.15, 3.8)
	mid_platform.position = Vector3(0, 5.0, 0)
	mid_platform.material = _make_material(COLOR_WOOD)
	tower.add_child(mid_platform)

# ---- Trees ----
func _create_trees() -> void:
	var trees_parent := Node3D.new()
	trees_parent.name = "Trees"
	add_child(trees_parent)
	# Scattered tree positions around the village
	var tree_positions := [
		Vector3(-30, 0, -5), Vector3(-28, 0, 5), Vector3(-32, 0, 15),
		Vector3(-25, 0, 20), Vector3(-18, 0, 22), Vector3(-10, 0, 20),
		Vector3(5, 0, 22), Vector3(15, 0, 20), Vector3(25, 0, 18),
		Vector3(30, 0, 12), Vector3(32, 0, -5), Vector3(30, 0, -15),
		Vector3(25, 0, -22), Vector3(15, 0, -25), Vector3(5, 0, -28),
		Vector3(-5, 0, -25), Vector3(-15, 0, -22), Vector3(-25, 0, -18),
		Vector3(-35, 0, 0), Vector3(-33, 0, -12), Vector3(35, 0, 5),
		Vector3(20, 0, 25), Vector3(-8, 0, 28), Vector3(12, 0, -28),
		Vector3(-30, 0, 25), Vector3(33, 0, -20), Vector3(-20, 0, -25),
		Vector3(28, 0, 22), Vector3(-35, 0, 10), Vector3(0, 0, 30),
	]
	for pos in tree_positions:
		_build_tree(trees_parent, pos)

func _build_tree(parent: Node3D, pos: Vector3) -> void:
	var tree := Node3D.new()
	tree.position = pos
	tree.rotation_degrees.y = rng.randf_range(0, 360)
	parent.add_child(tree)
	var trunk_h := rng.randf_range(1.5, 3.0)
	var trunk_r := rng.randf_range(0.15, 0.25)
	# Trunk
	var trunk := CSGCylinder3D.new()
	trunk.radius = trunk_r
	trunk.height = trunk_h
	trunk.sides = 6
	trunk.position = Vector3(0, trunk_h / 2.0, 0)
	trunk.material = _make_material(COLOR_TREE_TRUNK)
	tree.add_child(trunk)
	# Foliage layers (2-3 cones stacked)
	var layers := rng.randi_range(2, 3)
	var leaf_color: Color = COLOR_TREE_LEAVES if rng.randf() > 0.4 else COLOR_TREE_DARK
	for i in range(layers):
		var cone := CSGCylinder3D.new()
		cone.radius = rng.randf_range(1.0, 1.8) - i * 0.3
		cone.height = rng.randf_range(1.5, 2.5)
		cone.sides = 6
		cone.cone = true
		cone.position = Vector3(0, trunk_h + i * 1.0 + 0.5, 0)
		cone.material = _make_material(leaf_color)
		tree.add_child(cone)

# ---- Fences ----
func _create_fences() -> void:
	var fences_parent := Node3D.new()
	fences_parent.name = "Fences"
	add_child(fences_parent)
	# Fence segments along village perimeter
	# South edge
	_build_fence_line(fences_parent, Vector3(-35, 0, -30), Vector3(35, 0, -30), 3.0)
	# North edge
	_build_fence_line(fences_parent, Vector3(-35, 0, 30), Vector3(35, 0, 30), 3.0)
	# West edge
	_build_fence_line(fences_parent, Vector3(-35, 0, -30), Vector3(-35, 0, 30), 3.0)
	# East edge
	_build_fence_line(fences_parent, Vector3(35, 0, -30), Vector3(35, 0, 30), 3.0)

func _build_fence_line(parent: Node3D, from: Vector3, to: Vector3, spacing: float) -> void:
	var direction := (to - from)
	var length := direction.length()
	var dir_norm := direction.normalized()
	var segments := int(length / spacing)
	for i in range(segments + 1):
		var pos := from + dir_norm * (i * spacing)
		# Fence post
		var post := CSGBox3D.new()
		post.size = Vector3(0.12, 1.2, 0.12)
		post.position = pos + Vector3(0, 0.6, 0)
		post.material = _make_material(COLOR_FENCE)
		parent.add_child(post)
	# Horizontal rails
	for i in range(segments):
		var start := from + dir_norm * (i * spacing)
		var mid := start + dir_norm * (spacing / 2.0)
		# Determine rail orientation
		var rail_size: Vector3
		if abs(dir_norm.x) > abs(dir_norm.z):
			rail_size = Vector3(spacing, 0.08, 0.06)
		else:
			rail_size = Vector3(0.06, 0.08, spacing)
		# Lower rail
		var rail1 := CSGBox3D.new()
		rail1.size = rail_size
		rail1.position = mid + Vector3(0, 0.35, 0)
		rail1.material = _make_material(COLOR_FENCE)
		parent.add_child(rail1)
		# Upper rail
		var rail2 := CSGBox3D.new()
		rail2.size = rail_size
		rail2.position = mid + Vector3(0, 0.85, 0)
		rail2.material = _make_material(COLOR_FENCE)
		parent.add_child(rail2)

# ---- Player ----
func _create_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.position = Vector3(0, 1.0, 5)
	# Load and attach player script
	var script := load("res://player.gd")
	player.set_script(script)
	# Collision shape (capsule)
	var col := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.35
	capsule.height = 1.8
	col.shape = capsule
	col.position = Vector3(0, 0.9, 0)
	player.add_child(col)
	# Camera at eye level
	var cam := Camera3D.new()
	cam.name = "Camera3D"
	cam.position = Vector3(0, 1.6, 0)
	cam.fov = 70.0
	cam.near = 0.1
	cam.far = 200.0
	player.add_child(cam)
	# Footstep audio player
	var step_player := AudioStreamPlayer3D.new()
	step_player.name = "StepPlayer"
	step_player.unit_size = 3.0
	step_player.max_db = -6.0
	player.add_child(step_player)
	add_child(player)