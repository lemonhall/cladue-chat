class_name DefenseBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "watchtower", "count": 1, "zone": VillageZones.WATCHTOWER_NW, "builder": build_watchtower},
		{"type": "watchtower", "count": 1, "zone": VillageZones.WATCHTOWER_NE, "builder": build_watchtower},
		{"type": "watchtower", "count": 1, "zone": VillageZones.WATCHTOWER_SW, "builder": build_watchtower},
		{"type": "watchtower", "count": 1, "zone": VillageZones.WATCHTOWER_SE, "builder": build_watchtower},
		{"type": "guardhouse", "count": 3, "zone": VillageZones.DEFENSE, "builder": build_guardhouse},
		{"type": "stone_wall", "count": 4, "zone": VillageZones.DEFENSE, "builder": build_stone_wall},
		{"type": "stone_wall", "count": 4, "zone": VillageZones.NOBLE, "builder": build_stone_wall},
		{"type": "gate", "count": 2, "zone": VillageZones.DEFENSE, "builder": build_gate},
		{"type": "barracks", "count": 2, "zone": VillageZones.DEFENSE, "builder": build_barracks},
		{"type": "armory", "count": 1, "zone": VillageZones.DEFENSE, "builder": build_armory},
		{"type": "training_dummy", "count": 4, "zone": VillageZones.DEFENSE, "builder": build_training_dummy},
		{"type": "weapon_rack", "count": 3, "zone": VillageZones.DEFENSE, "builder": build_weapon_rack},
		{"type": "patrol_post", "count": 3, "zone": VillageZones.DEFENSE, "builder": build_patrol_post},
		{"type": "battlement", "count": 4, "zone": VillageZones.DEFENSE, "builder": build_battlement},
		{"type": "arrow_slit_wall", "count": 4, "zone": VillageZones.DEFENSE, "builder": build_arrow_slit_wall},
		{"type": "guard_tent", "count": 3, "zone": VillageZones.DEFENSE, "builder": build_guard_tent},
	]

func build_watchtower(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 5.0)
	if pos == null: return
	var tw := Node3D.new()
	tw.position = pos
	tw.add_to_group("watchtowers")
	parent.add_child(tw)
	# Store climb metadata
	tw.set_meta("climb_top_y", 10.5)
	tw.set_meta("climb_bottom_y", 1.0)
	# Base platform
	var base_box := CSGBox3D.new()
	base_box.size = Vector3(4.0, 0.5, 4.0)
	base_box.position = Vector3(0, 0.25, 0)
	base_box.material = _make_mat(VillageColors.STONE)
	tw.add_child(base_box)
	# 4 corner posts
	for x in [-1.5, 1.5]:
		for z in [-1.5, 1.5]:
			var post := CSGBox3D.new()
			post.size = Vector3(0.4, 12.0, 0.4)
			post.position = Vector3(x, 6.0, z)
			post.material = _make_mat(VillageColors.WOOD)
			tw.add_child(post)
	# Top platform
	var platform := CSGBox3D.new()
	platform.size = Vector3(4.5, 0.3, 4.5)
	platform.position = Vector3(0, 10.0, 0)
	platform.material = _make_mat(VillageColors.WOOD)
	tw.add_child(platform)
	# Railings
	for side in [
		{"s": Vector3(4.5, 1.0, 0.15), "p": Vector3(0, 10.65, 2.2)},
		{"s": Vector3(4.5, 1.0, 0.15), "p": Vector3(0, 10.65, -2.2)},
		{"s": Vector3(0.15, 1.0, 4.5), "p": Vector3(2.2, 10.65, 0)},
		{"s": Vector3(0.15, 1.0, 4.5), "p": Vector3(-2.2, 10.65, 0)},
	]:
		var rail := CSGBox3D.new()
		rail.size = side["s"]
		rail.position = side["p"]
		rail.material = _make_mat(VillageColors.WOOD)
		tw.add_child(rail)
	# Roof
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(5.0, 2.5, 5.0)
	roof.mesh = rm
	roof.position = Vector3(0, 12.4, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	tw.add_child(roof)
	# Mid platform
	var mid_platform := CSGBox3D.new()
	mid_platform.size = Vector3(3.8, 0.15, 3.8)
	mid_platform.position = Vector3(0, 5.0, 0)
	mid_platform.material = _make_mat(VillageColors.WOOD)
	tw.add_child(mid_platform)
	# Interaction Area3D
	var area := Area3D.new()
	area.name = "ClimbArea"
	var col_shape := CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = Vector3(6.0, 3.0, 6.0)
	col_shape.shape = box_shape
	col_shape.position = Vector3(0, 1.5, 0)
	area.add_child(col_shape)
	tw.add_child(area)

func build_guardhouse(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 5.0)
	if pos == null: return
	var gh := Node3D.new()
	gh.position = pos
	gh.rotation_degrees.y = _random_rotation()
	parent.add_child(gh)
	var body := CSGBox3D.new()
	body.size = Vector3(5.0, 3.5, 4.0)
	body.position = Vector3(0, 1.75, 0)
	body.material = _make_mat(VillageColors.GUARD_STONE)
	body.use_collision = true
	gh.add_child(body)
	var top := CSGBox3D.new()
	top.size = Vector3(5.5, 0.3, 4.5)
	top.position = Vector3(0, 3.65, 0)
	top.material = _make_mat(VillageColors.GUARD_STONE)
	gh.add_child(top)
	for i in range(4):
		for z_off in [-2.0, 2.0]:
			var merlon := CSGBox3D.new()
			merlon.size = Vector3(0.6, 0.6, 0.4)
			merlon.position = Vector3(-2.0 + i * 1.3, 4.1, z_off)
			merlon.material = _make_mat(VillageColors.GUARD_STONE)
			gh.add_child(merlon)
	for z_off in [-1.0, 1.0]:
		var slit := CSGBox3D.new()
		slit.size = Vector3(0.1, 0.8, 0.15)
		slit.position = Vector3(2.55, 2.0, z_off)
		slit.material = _make_mat(VillageColors.STONE_DARK)
		gh.add_child(slit)
	var door := CSGBox3D.new()
	door.size = Vector3(1.2, 2.0, 0.1)
	door.position = Vector3(0, 1.0, 2.05)
	door.material = _make_mat(VillageColors.DOOR)
	gh.add_child(door)

func build_stone_wall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 1.5, 1.0)
	if pos == null: return
	var wall := CSGBox3D.new()
	wall.size = Vector3(5.0, 2.0, 0.8)
	wall.position = pos + Vector3(0, 1.0, 0)
	wall.rotation_degrees.y = _random_rotation()
	wall.material = _make_mat(VillageColors.GUARD_STONE)
	wall.use_collision = true
	parent.add_child(wall)

func build_gate(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 3.0)
	if pos == null: return
	var gate := Node3D.new()
	gate.position = pos
	gate.rotation_degrees.y = _random_rotation()
	parent.add_child(gate)
	# Left pillar
	var lp := CSGBox3D.new()
	lp.size = Vector3(1.0, 4.0, 1.0)
	lp.position = Vector3(-2.0, 2.0, 0)
	lp.material = _make_mat(VillageColors.STONE)
	lp.use_collision = true
	gate.add_child(lp)
	# Right pillar
	var rp := CSGBox3D.new()
	rp.size = Vector3(1.0, 4.0, 1.0)
	rp.position = Vector3(2.0, 2.0, 0)
	rp.material = _make_mat(VillageColors.STONE)
	rp.use_collision = true
	gate.add_child(rp)
	# Arch beam
	var beam := CSGBox3D.new()
	beam.size = Vector3(5.0, 0.8, 1.0)
	beam.position = Vector3(0, 4.4, 0)
	beam.material = _make_mat(VillageColors.STONE)
	gate.add_child(beam)
	# Gate door
	var door := CSGBox3D.new()
	door.size = Vector3(3.0, 3.5, 0.15)
	door.position = Vector3(0, 1.75, 0)
	door.material = _make_mat(VillageColors.WOOD)
	gate.add_child(door)

func build_barracks(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 6.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 9.0, 3.5, 5.0, VillageColors.GUARD_STONE, VillageColors.ROOF_DARK)
	for i in range(3):
		var dr := CSGBox3D.new()
		dr.size = Vector3(0.8, 1.6, 0.1)
		dr.position = Vector3(-3.0 + i * 3.0, 0.8, 2.55)
		dr.material = _make_mat(VillageColors.DOOR)
		bld.add_child(dr)

func build_armory(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 5.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 5.0, 3.5, 4.0, VillageColors.STONE_DARK, VillageColors.ROOF_DARK)
	# Heavy iron door
	var hdoor := CSGBox3D.new()
	hdoor.size = Vector3(1.5, 2.2, 0.15)
	hdoor.position = Vector3(0, 1.1, 2.05)
	hdoor.material = _make_mat(VillageColors.IRON)
	bld.add_child(hdoor)

func build_training_dummy(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var dummy := Node3D.new()
	dummy.position = pos
	dummy.rotation_degrees.y = _random_rotation()
	parent.add_child(dummy)
	# Pole
	var pole := CSGCylinder3D.new()
	pole.radius = 0.06
	pole.height = 2.0
	pole.sides = 6
	pole.position = Vector3(0, 1.0, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	dummy.add_child(pole)
	# Crossbar (arms)
	var bar := CSGBox3D.new()
	bar.size = Vector3(1.2, 0.1, 0.1)
	bar.position = Vector3(0, 1.6, 0)
	bar.material = _make_mat(VillageColors.WOOD)
	dummy.add_child(bar)
	# Body target
	var target := CSGCylinder3D.new()
	target.radius = 0.25
	target.height = 0.8
	target.sides = 8
	target.position = Vector3(0, 1.2, 0)
	target.material = _make_mat(VillageColors.HAY)
	dummy.add_child(target)

func build_weapon_rack(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.0, 1.0)
	if pos == null: return
	var rack := Node3D.new()
	rack.position = pos
	rack.rotation_degrees.y = _random_rotation()
	parent.add_child(rack)
	var frame := CSGBox3D.new()
	frame.size = Vector3(1.5, 1.8, 0.15)
	frame.position = Vector3(0, 0.9, 0)
	frame.material = _make_mat(VillageColors.WOOD)
	rack.add_child(frame)
	# Weapon slots
	for i in range(3):
		var slot := CSGBox3D.new()
		slot.size = Vector3(0.08, 1.4, 0.08)
		slot.position = Vector3(-0.4 + i * 0.4, 0.7, 0.1)
		slot.material = _make_mat(VillageColors.IRON)
		rack.add_child(slot)

func build_patrol_post(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var pp := Node3D.new()
	pp.position = pos
	parent.add_child(pp)
	var post := CSGBox3D.new()
	post.size = Vector3(0.15, 2.5, 0.15)
	post.position = Vector3(0, 1.25, 0)
	post.material = _make_mat(VillageColors.WOOD)
	pp.add_child(post)
	# Lantern
	var lantern := CSGBox3D.new()
	lantern.size = Vector3(0.25, 0.3, 0.25)
	lantern.position = Vector3(0, 2.65, 0)
	lantern.material = _make_mat(VillageColors.YELLOW_LIGHT)
	pp.add_child(lantern)
	# Base
	var base := CSGBox3D.new()
	base.size = Vector3(0.8, 0.15, 0.8)
	base.position = Vector3(0, 0.08, 0)
	base.material = _make_mat(VillageColors.STONE)
	pp.add_child(base)

func build_battlement(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 2.0, 1.0)
	if pos == null: return
	var batt := Node3D.new()
	batt.position = pos
	batt.rotation_degrees.y = _random_rotation()
	parent.add_child(batt)
	# Wall base
	var wall := CSGBox3D.new()
	wall.size = Vector3(5.0, 2.5, 0.8)
	wall.position = Vector3(0, 1.25, 0)
	wall.material = _make_mat(VillageColors.GUARD_STONE)
	wall.use_collision = true
	batt.add_child(wall)
	# Merlons
	for i in range(4):
		var merlon := CSGBox3D.new()
		merlon.size = Vector3(0.8, 0.6, 0.8)
		merlon.position = Vector3(-1.8 + i * 1.2, 2.8, 0)
		merlon.material = _make_mat(VillageColors.GUARD_STONE)
		batt.add_child(merlon)

func build_arrow_slit_wall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 1.5, 1.0)
	if pos == null: return
	var asw := Node3D.new()
	asw.position = pos
	asw.rotation_degrees.y = _random_rotation()
	parent.add_child(asw)
	var wall := CSGBox3D.new()
	wall.size = Vector3(4.0, 3.0, 0.8)
	wall.position = Vector3(0, 1.5, 0)
	wall.material = _make_mat(VillageColors.GUARD_STONE)
	wall.use_collision = true
	asw.add_child(wall)
	# Arrow slits
	for i in range(3):
		var slit := CSGBox3D.new()
		slit.size = Vector3(0.1, 0.8, 0.15)
		slit.position = Vector3(-1.2 + i * 1.2, 2.0, 0.4)
		slit.material = _make_mat(VillageColors.STONE_DARK)
		asw.add_child(slit)

func build_guard_tent(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 3.5)
	if pos == null: return
	var tent := Node3D.new()
	tent.position = pos
	tent.rotation_degrees.y = _random_rotation()
	parent.add_child(tent)
	# Tent body (prism)
	var body := CSGMesh3D.new()
	var pm := PrismMesh.new()
	pm.size = Vector3(3.0, 2.5, 3.0)
	body.mesh = pm
	body.position = Vector3(0, 1.25, 0)
	body.material = _make_mat(VillageColors.CLOTH_WHITE)
	tent.add_child(body)
	# Center pole
	var pole := CSGCylinder3D.new()
	pole.radius = 0.05
	pole.height = 2.5
	pole.sides = 6
	pole.position = Vector3(0, 1.25, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	tent.add_child(pole)
