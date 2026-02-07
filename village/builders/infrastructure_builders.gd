class_name InfrastructureBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "well", "count": 1, "zone": VillageZones.TOWN_CENTER, "builder": build_well},
		{"type": "well", "count": 1, "zone": VillageZones.RESIDENTIAL_W, "builder": build_well},
		{"type": "well", "count": 1, "zone": VillageZones.RESIDENTIAL_E, "builder": build_well},
		{"type": "fountain", "count": 1, "zone": VillageZones.TOWN_CENTER, "builder": build_fountain},
		{"type": "archway", "count": 2, "zone": VillageZones.TOWN_CENTER, "builder": build_archway},
		{"type": "road_sign", "count": 6, "zone": VillageZones.FULL_VILLAGE, "builder": build_road_sign},
		{"type": "milestone", "count": 4, "zone": VillageZones.FULL_VILLAGE, "builder": build_milestone},
		{"type": "hitching_post", "count": 6, "zone": VillageZones.FULL_VILLAGE, "builder": build_hitching_post},
		{"type": "water_pump", "count": 3, "zone": VillageZones.FULL_VILLAGE, "builder": build_water_pump},
		{"type": "drain_grate", "count": 4, "zone": VillageZones.TOWN_CENTER, "builder": build_drain_grate},
		{"type": "cobblestone_patch", "count": 6, "zone": VillageZones.TOWN_CENTER, "builder": build_cobblestone_patch},
		{"type": "stepping_path", "count": 4, "zone": VillageZones.NOBLE, "builder": build_stepping_path},
	]

func build_well(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 2.5)
	if pos == null: return
	var well := Node3D.new()
	well.position = pos
	parent.add_child(well)
	var base_cyl := CSGCylinder3D.new()
	base_cyl.radius = 1.0
	base_cyl.height = 1.0
	base_cyl.sides = 8
	base_cyl.position = Vector3(0, 0.5, 0)
	base_cyl.material = _make_mat(VillageColors.STONE)
	base_cyl.use_collision = true
	well.add_child(base_cyl)
	var hole := CSGCylinder3D.new()
	hole.radius = 0.7
	hole.height = 1.1
	hole.sides = 8
	hole.position = Vector3(0, 0.5, 0)
	hole.operation = CSGShape3D.OPERATION_SUBTRACTION
	hole.material = _make_mat(VillageColors.STONE_DARK)
	base_cyl.add_child(hole)
	for sx in [-0.7, 0.7]:
		var post := CSGBox3D.new()
		post.size = Vector3(0.12, 2.0, 0.12)
		post.position = Vector3(sx, 1.5, 0)
		post.material = _make_mat(VillageColors.WOOD)
		well.add_child(post)
	var bar := CSGBox3D.new()
	bar.size = Vector3(1.6, 0.1, 0.1)
	bar.position = Vector3(0, 2.5, 0)
	bar.material = _make_mat(VillageColors.WOOD)
	well.add_child(bar)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(2.0, 0.6, 1.5)
	roof.mesh = rm
	roof.position = Vector3(0, 2.8, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	well.add_child(roof)

func build_fountain(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 5.0)
	if pos == null: return
	var ft := Node3D.new()
	ft.position = pos
	parent.add_child(ft)
	var basin := CSGCylinder3D.new()
	basin.radius = 2.0
	basin.height = 0.8
	basin.sides = 16
	basin.position = Vector3(0, 0.4, 0)
	basin.material = _make_mat(VillageColors.STONE)
	basin.use_collision = true
	ft.add_child(basin)
	var water := CSGCylinder3D.new()
	water.radius = 1.7
	water.height = 0.5
	water.sides = 16
	water.position = Vector3(0, 0.55, 0)
	water.material = _make_mat(VillageColors.WATER)
	ft.add_child(water)
	var pillar := CSGCylinder3D.new()
	pillar.radius = 0.25
	pillar.height = 2.0
	pillar.sides = 8
	pillar.position = Vector3(0, 1.0, 0)
	pillar.material = _make_mat(VillageColors.STONE)
	ft.add_child(pillar)
	var bowl := CSGCylinder3D.new()
	bowl.radius = 0.6
	bowl.height = 0.3
	bowl.sides = 12
	bowl.position = Vector3(0, 2.15, 0)
	bowl.material = _make_mat(VillageColors.STONE)
	ft.add_child(bowl)

func build_archway(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 2.0)
	if pos == null: return
	var arch := Node3D.new()
	arch.position = pos
	arch.rotation_degrees.y = ctx.rng.randf_range(0, 180)
	parent.add_child(arch)
	var lp := CSGBox3D.new()
	lp.size = Vector3(0.8, 4.0, 0.8)
	lp.position = Vector3(-1.5, 2.0, 0)
	lp.material = _make_mat(VillageColors.STONE)
	lp.use_collision = true
	arch.add_child(lp)
	var rp := CSGBox3D.new()
	rp.size = Vector3(0.8, 4.0, 0.8)
	rp.position = Vector3(1.5, 2.0, 0)
	rp.material = _make_mat(VillageColors.STONE)
	rp.use_collision = true
	arch.add_child(rp)
	var beam := CSGBox3D.new()
	beam.size = Vector3(3.8, 0.6, 1.0)
	beam.position = Vector3(0, 4.3, 0)
	beam.material = _make_mat(VillageColors.STONE)
	arch.add_child(beam)

func build_road_sign(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var rs := Node3D.new()
	rs.position = pos
	rs.rotation_degrees.y = _random_rotation()
	parent.add_child(rs)
	var post := CSGBox3D.new()
	post.size = Vector3(0.1, 2.0, 0.1)
	post.position = Vector3(0, 1.0, 0)
	post.material = _make_mat(VillageColors.WOOD)
	rs.add_child(post)
	var sign_board := CSGBox3D.new()
	sign_board.size = Vector3(0.8, 0.3, 0.05)
	sign_board.position = Vector3(0.3, 1.7, 0)
	sign_board.material = _make_mat(VillageColors.WOOD)
	rs.add_child(sign_board)

func build_milestone(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var ms := CSGBox3D.new()
	ms.size = Vector3(0.4, 0.8, 0.3)
	ms.position = pos + Vector3(0, 0.4, 0)
	ms.material = _make_mat(VillageColors.STONE)
	parent.add_child(ms)

func build_hitching_post(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.0, 1.0)
	if pos == null: return
	var hp := Node3D.new()
	hp.position = pos
	hp.rotation_degrees.y = _random_rotation()
	parent.add_child(hp)
	for x in [-0.6, 0.6]:
		var post := CSGBox3D.new()
		post.size = Vector3(0.1, 1.2, 0.1)
		post.position = Vector3(x, 0.6, 0)
		post.material = _make_mat(VillageColors.WOOD)
		hp.add_child(post)
	var bar := CSGBox3D.new()
	bar.size = Vector3(1.4, 0.08, 0.08)
	bar.position = Vector3(0, 1.0, 0)
	bar.material = _make_mat(VillageColors.WOOD)
	hp.add_child(bar)

func build_water_pump(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var wp := Node3D.new()
	wp.position = pos
	parent.add_child(wp)
	var base := CSGBox3D.new()
	base.size = Vector3(0.6, 0.3, 0.6)
	base.position = Vector3(0, 0.15, 0)
	base.material = _make_mat(VillageColors.STONE)
	wp.add_child(base)
	var pipe := CSGCylinder3D.new()
	pipe.radius = 0.08
	pipe.height = 1.2
	pipe.sides = 6
	pipe.position = Vector3(0, 0.9, 0)
	pipe.material = _make_mat(VillageColors.IRON)
	wp.add_child(pipe)
	var handle := CSGBox3D.new()
	handle.size = Vector3(0.5, 0.06, 0.06)
	handle.position = Vector3(0.25, 1.3, 0)
	handle.material = _make_mat(VillageColors.IRON)
	wp.add_child(handle)
	var spout := CSGCylinder3D.new()
	spout.radius = 0.05
	spout.height = 0.3
	spout.sides = 6
	spout.position = Vector3(0, 0.6, 0.2)
	spout.rotation_degrees.x = 45
	spout.material = _make_mat(VillageColors.IRON)
	wp.add_child(spout)

func build_drain_grate(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var grate := CSGBox3D.new()
	grate.size = Vector3(0.8, 0.05, 0.8)
	grate.position = pos + Vector3(0, 0.03, 0)
	grate.material = _make_mat(VillageColors.IRON)
	parent.add_child(grate)

func build_cobblestone_patch(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 3.0, 1.0)
	if pos == null: return
	var patch := CSGCylinder3D.new()
	patch.radius = 1.5
	patch.height = 0.05
	patch.sides = 8
	patch.position = pos + Vector3(0, 0.03, 0)
	patch.material = _make_mat(VillageColors.STONE)
	parent.add_child(patch)

func build_stepping_path(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 2.0, 1.0)
	if pos == null: return
	var sp := Node3D.new()
	sp.position = pos
	sp.rotation_degrees.y = _random_rotation()
	parent.add_child(sp)
	for i in range(5):
		var stone := CSGCylinder3D.new()
		stone.radius = 0.3
		stone.height = 0.06
		stone.sides = 6
		stone.position = Vector3(-1.5 + i * 0.8, 0.03, ctx.rng.randf_range(-0.2, 0.2))
		stone.material = _make_mat(VillageColors.STONE)
		sp.add_child(stone)
