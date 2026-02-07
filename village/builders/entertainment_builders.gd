class_name EntertainmentBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "stage", "count": 1, "zone": VillageZones.TOWN_CENTER, "builder": build_stage},
		{"type": "arena_ring", "count": 1, "zone": VillageZones.DEFENSE, "builder": build_arena_ring},
		{"type": "puppet_theater", "count": 1, "zone": VillageZones.MARKET, "builder": build_puppet_theater},
		{"type": "maypole", "count": 1, "zone": VillageZones.TOWN_CENTER, "builder": build_maypole},
		{"type": "bonfire_pit", "count": 2, "zone": VillageZones.FULL_VILLAGE, "builder": build_bonfire_pit},
		{"type": "game_table", "count": 3, "zone": VillageZones.MARKET, "builder": build_game_table},
	]

func build_stage(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 7.0, 5.0)
	if pos == null: return
	var stage := Node3D.new()
	stage.position = pos
	stage.rotation_degrees.y = _random_rotation()
	parent.add_child(stage)
	# Platform
	var platform := CSGBox3D.new()
	platform.size = Vector3(6.0, 0.8, 4.0)
	platform.position = Vector3(0, 0.4, 0)
	platform.material = _make_mat(VillageColors.WOOD)
	platform.use_collision = true
	stage.add_child(platform)
	# Back wall
	var back := CSGBox3D.new()
	back.size = Vector3(6.0, 3.0, 0.2)
	back.position = Vector3(0, 2.3, -2.0)
	back.material = _make_mat(VillageColors.WOOD)
	stage.add_child(back)
	# Side curtain poles
	for x in [-3.0, 3.0]:
		var pole := CSGCylinder3D.new()
		pole.radius = 0.08
		pole.height = 3.5
		pole.sides = 6
		pole.position = Vector3(x, 2.55, 0)
		pole.material = _make_mat(VillageColors.WOOD)
		stage.add_child(pole)
	# Curtain rod
	var rod := CSGBox3D.new()
	rod.size = Vector3(6.0, 0.08, 0.08)
	rod.position = Vector3(0, 4.3, 0)
	rod.material = _make_mat(VillageColors.IRON)
	stage.add_child(rod)
	# Curtains
	for x in [-2.5, 2.5]:
		var curtain := CSGBox3D.new()
		curtain.size = Vector3(1.0, 2.5, 0.05)
		curtain.position = Vector3(x, 3.05, 0)
		curtain.material = _make_mat(VillageColors.CLOTH_RED)
		stage.add_child(curtain)

func build_arena_ring(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 10.0)
	if pos == null: return
	var arena := Node3D.new()
	arena.position = pos
	parent.add_child(arena)
	# Ring of posts
	for i in range(12):
		var angle := i * (TAU / 12.0)
		var post := CSGCylinder3D.new()
		post.radius = 0.1
		post.height = 1.2
		post.sides = 6
		post.position = Vector3(cos(angle) * 4.0, 0.6, sin(angle) * 4.0)
		post.material = _make_mat(VillageColors.WOOD)
		arena.add_child(post)
	# Rope rails (simplified as thin boxes)
	for y in [0.5, 0.9]:
		var ring := CSGCylinder3D.new()
		ring.radius = 4.0
		ring.height = 0.04
		ring.sides = 16
		ring.position = Vector3(0, y, 0)
		ring.material = _make_mat(VillageColors.HAY)
		arena.add_child(ring)
	# Sand floor
	var arena_floor := CSGCylinder3D.new()
	arena_floor.radius = 4.0
	arena_floor.height = 0.05
	arena_floor.sides = 16
	arena_floor.position = Vector3(0, 0.03, 0)
	arena_floor.material = _make_mat(VillageColors.SAND)
	arena.add_child(arena_floor)

func build_puppet_theater(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 3.0)
	if pos == null: return
	var pt := Node3D.new()
	pt.position = pos
	pt.rotation_degrees.y = _random_rotation()
	parent.add_child(pt)
	# Frame
	var frame := CSGBox3D.new()
	frame.size = Vector3(3.0, 2.5, 0.3)
	frame.position = Vector3(0, 1.25, 0)
	frame.material = _make_mat(VillageColors.WOOD)
	pt.add_child(frame)
	# Stage opening
	var opening := CSGBox3D.new()
	opening.size = Vector3(2.0, 1.2, 0.1)
	opening.position = Vector3(0, 1.8, 0.15)
	opening.material = _make_mat(VillageColors.CLOTH_RED)
	pt.add_child(opening)
	# Curtain top
	var curtain := CSGBox3D.new()
	curtain.size = Vector3(2.5, 0.4, 0.1)
	curtain.position = Vector3(0, 2.3, 0.15)
	curtain.material = _make_mat(VillageColors.CLOTH_RED)
	pt.add_child(curtain)

func build_maypole(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 3.0)
	if pos == null: return
	var mp := Node3D.new()
	mp.position = pos
	parent.add_child(mp)
	# Pole
	var pole := CSGCylinder3D.new()
	pole.radius = 0.1
	pole.height = 6.0
	pole.sides = 8
	pole.position = Vector3(0, 3.0, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	mp.add_child(pole)
	# Top disc
	var disc := CSGCylinder3D.new()
	disc.radius = 0.8
	disc.height = 0.1
	disc.sides = 12
	disc.position = Vector3(0, 6.0, 0)
	disc.material = _make_mat(VillageColors.WOOD)
	mp.add_child(disc)
	# Ribbons
	var colors := [VillageColors.CLOTH_RED, VillageColors.CLOTH_BLUE, VillageColors.YELLOW_LIGHT, VillageColors.CLOTH_WHITE]
	for i in range(4):
		var ribbon := CSGBox3D.new()
		ribbon.size = Vector3(0.05, 3.0, 0.02)
		var angle := i * (TAU / 4.0)
		ribbon.position = Vector3(cos(angle) * 0.5, 4.5, sin(angle) * 0.5)
		ribbon.rotation_degrees.z = 15
		ribbon.material = _make_mat(colors[i])
		mp.add_child(ribbon)

func build_bonfire_pit(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 3.0, 1.0)
	if pos == null: return
	var pit := Node3D.new()
	pit.position = pos
	parent.add_child(pit)
	# Stone ring
	for i in range(8):
		var angle := i * (TAU / 8.0)
		var stone := CSGBox3D.new()
		stone.size = Vector3(0.4, 0.3, 0.4)
		stone.position = Vector3(cos(angle) * 1.0, 0.15, sin(angle) * 1.0)
		stone.rotation_degrees.y = rad_to_deg(angle)
		stone.material = _make_mat(VillageColors.STONE_DARK)
		pit.add_child(stone)
	# Logs
	for i in range(3):
		var fire_log := CSGCylinder3D.new()
		fire_log.radius = 0.1
		fire_log.height = 1.0
		fire_log.sides = 6
		fire_log.position = Vector3(0, 0.3, 0)
		fire_log.rotation_degrees.z = 60 + i * 60
		fire_log.rotation_degrees.y = i * 60
		fire_log.material = _make_mat(VillageColors.WOOD)
		pit.add_child(fire_log)

func build_game_table(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 2.5, 1.0)
	if pos == null: return
	var gt := Node3D.new()
	gt.position = pos
	gt.rotation_degrees.y = _random_rotation()
	parent.add_child(gt)
	# Table
	var table := CSGBox3D.new()
	table.size = Vector3(1.2, 0.08, 1.2)
	table.position = Vector3(0, 0.75, 0)
	table.material = _make_mat(VillageColors.WOOD)
	gt.add_child(table)
	# Legs
	for x in [-0.5, 0.5]:
		for z in [-0.5, 0.5]:
			var leg := CSGBox3D.new()
			leg.size = Vector3(0.08, 0.75, 0.08)
			leg.position = Vector3(x, 0.375, z)
			leg.material = _make_mat(VillageColors.WOOD)
			gt.add_child(leg)
	# Stools
	for side in [Vector3(0.8, 0, 0), Vector3(-0.8, 0, 0)]:
		var stool := CSGCylinder3D.new()
		stool.radius = 0.2
		stool.height = 0.5
		stool.sides = 8
		stool.position = side + Vector3(0, 0.25, 0)
		stool.material = _make_mat(VillageColors.WOOD)
		gt.add_child(stool)
