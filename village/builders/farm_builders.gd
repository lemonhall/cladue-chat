class_name FarmBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "barn", "count": 4, "zone": VillageZones.FARM, "builder": build_barn},
		{"type": "stable", "count": 3, "zone": VillageZones.FARM, "builder": build_stable},
		{"type": "windmill", "count": 2, "zone": VillageZones.FARM, "builder": build_windmill},
		{"type": "shed", "count": 4, "zone": VillageZones.FARM, "builder": build_shed},
		{"type": "silo", "count": 3, "zone": VillageZones.FARM, "builder": build_silo},
		{"type": "chicken_coop", "count": 4, "zone": VillageZones.FARM, "builder": build_chicken_coop},
		{"type": "pig_pen", "count": 3, "zone": VillageZones.FARM, "builder": build_pig_pen},
		{"type": "farmhouse", "count": 2, "zone": VillageZones.FARM, "builder": build_farmhouse},
		{"type": "hay_loft", "count": 2, "zone": VillageZones.FARM, "builder": build_hay_loft},
		{"type": "grain_store", "count": 2, "zone": VillageZones.FARM, "builder": build_grain_store},
		{"type": "water_trough", "count": 4, "zone": VillageZones.FARM, "builder": build_water_trough},
		{"type": "scarecrow", "count": 6, "zone": VillageZones.FARM, "builder": build_scarecrow},
		{"type": "compost_bin", "count": 3, "zone": VillageZones.FARM, "builder": build_compost_bin},
		{"type": "tool_rack", "count": 4, "zone": VillageZones.FARM, "builder": build_tool_rack},
	]

func build_barn(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 8.0, 6.0)
	if pos == null: return
	var barn := Node3D.new()
	barn.position = pos
	barn.rotation_degrees.y = _random_rotation()
	parent.add_child(barn)
	var body := CSGBox3D.new()
	body.size = Vector3(8.0, 4.0, 6.0)
	body.position = Vector3(0, 2.0, 0)
	body.material = _make_mat(VillageColors.ROOF_BROWN)
	body.use_collision = true
	barn.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(9.0, 2.5, 7.0)
	roof.mesh = rm
	roof.position = Vector3(0, 5.25, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	barn.add_child(roof)
	var door := CSGBox3D.new()
	door.size = Vector3(2.5, 3.0, 0.1)
	door.position = Vector3(0, 1.5, 3.05)
	door.material = _make_mat(VillageColors.DOOR)
	barn.add_child(door)

func build_stable(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 5.0)
	if pos == null: return
	var st := Node3D.new()
	st.position = pos
	st.rotation_degrees.y = _random_rotation()
	parent.add_child(st)
	var body := CSGBox3D.new()
	body.size = Vector3(9.0, 3.0, 4.0)
	body.position = Vector3(0, 1.5, 0)
	body.material = _make_mat(VillageColors.WOOD)
	body.use_collision = true
	st.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(9.5, 1.5, 4.5)
	roof.mesh = rm
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	st.add_child(roof)
	for i in range(3):
		var divider := CSGBox3D.new()
		divider.size = Vector3(0.15, 2.5, 3.5)
		divider.position = Vector3(-3.0 + i * 3.0, 1.25, 0)
		divider.material = _make_mat(VillageColors.WOOD)
		st.add_child(divider)
	for i in range(4):
		var pillar := CSGBox3D.new()
		pillar.size = Vector3(0.2, 3.0, 0.2)
		pillar.position = Vector3(-4.25 + i * 3.0, 1.5, 2.05)
		pillar.material = _make_mat(VillageColors.WOOD)
		st.add_child(pillar)

func build_windmill(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 6.0)
	if pos == null: return
	var wm := Node3D.new()
	wm.position = pos
	parent.add_child(wm)
	var tower := CSGCylinder3D.new()
	tower.radius = 2.0
	tower.height = 8.0
	tower.sides = 12
	tower.position = Vector3(0, 4.0, 0)
	tower.material = _make_mat(VillageColors.WALL_WHITE)
	tower.use_collision = true
	wm.add_child(tower)
	var cone := CSGCylinder3D.new()
	cone.radius = 2.5
	cone.height = 3.0
	cone.sides = 12
	cone.cone = true
	cone.position = Vector3(0, 9.5, 0)
	cone.material = _make_mat(VillageColors.ROOF_DARK)
	wm.add_child(cone)
	for i in range(4):
		var blade := CSGBox3D.new()
		blade.size = Vector3(0.4, 5.0, 0.1)
		blade.position = Vector3(0, 7.0, 2.1)
		blade.rotation_degrees.z = i * 90.0
		blade.material = _make_mat(VillageColors.WOOD)
		wm.add_child(blade)
	var door := CSGBox3D.new()
	door.size = Vector3(1.0, 1.8, 0.1)
	door.position = Vector3(0, 0.9, 2.05)
	door.material = _make_mat(VillageColors.DOOR)
	wm.add_child(door)

func build_shed(parent: Node3D, zone: Rect2) -> void:
	var w := ctx.rng.randf_range(2.5, 3.5)
	var d := ctx.rng.randf_range(2.5, 3.5)
	var pos = _try_place(zone, w, d)
	if pos == null: return
	var h := ctx.rng.randf_range(2.0, 2.5)
	var shed := Node3D.new()
	shed.position = pos
	shed.rotation_degrees.y = _random_rotation()
	parent.add_child(shed)
	var body := CSGBox3D.new()
	body.size = Vector3(w, h, d)
	body.position = Vector3(0, h / 2.0, 0)
	body.material = _make_mat(VillageColors.WOOD)
	body.use_collision = true
	shed.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(w + 0.3, h * 0.4, d + 0.3)
	roof.mesh = rm
	roof.position = Vector3(0, h + h * 0.2, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	shed.add_child(roof)

func build_silo(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 3.0)
	if pos == null: return
	var silo := Node3D.new()
	silo.position = pos
	parent.add_child(silo)
	var body := CSGCylinder3D.new()
	body.radius = 1.2
	body.height = 5.0
	body.sides = 10
	body.position = Vector3(0, 2.5, 0)
	body.material = _make_mat(VillageColors.STONE)
	body.use_collision = true
	silo.add_child(body)
	var cap := CSGCylinder3D.new()
	cap.radius = 1.4
	cap.height = 1.5
	cap.sides = 10
	cap.cone = true
	cap.position = Vector3(0, 5.75, 0)
	cap.material = _make_mat(VillageColors.ROOF_DARK)
	silo.add_child(cap)

func build_chicken_coop(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 2.5)
	if pos == null: return
	var coop := Node3D.new()
	coop.position = pos
	coop.rotation_degrees.y = _random_rotation()
	parent.add_child(coop)
	var body := CSGBox3D.new()
	body.size = Vector3(2.5, 1.5, 2.0)
	body.position = Vector3(0, 0.75, 0)
	body.material = _make_mat(VillageColors.WOOD)
	body.use_collision = true
	coop.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(2.8, 0.8, 2.3)
	roof.mesh = rm
	roof.position = Vector3(0, 1.9, 0)
	roof.material = _make_mat(VillageColors.ROOF_BROWN)
	coop.add_child(roof)
	# Small door
	var door := CSGBox3D.new()
	door.size = Vector3(0.4, 0.6, 0.1)
	door.position = Vector3(0, 0.3, 1.05)
	door.material = _make_mat(VillageColors.DOOR)
	coop.add_child(door)
	# Fence enclosure
	for x in [-1.5, 1.5]:
		var post := CSGBox3D.new()
		post.size = Vector3(0.08, 1.0, 0.08)
		post.position = Vector3(x, 0.5, 1.5)
		post.material = _make_mat(VillageColors.WOOD)
		coop.add_child(post)

func build_pig_pen(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 4.0)
	if pos == null: return
	var pen := Node3D.new()
	pen.position = pos
	pen.rotation_degrees.y = _random_rotation()
	parent.add_child(pen)
	# Fence posts
	for x in [-2.0, 0.0, 2.0]:
		for z in [-1.5, 1.5]:
			var post := CSGBox3D.new()
			post.size = Vector3(0.12, 1.0, 0.12)
			post.position = Vector3(x, 0.5, z)
			post.material = _make_mat(VillageColors.WOOD)
			pen.add_child(post)
	# Fence rails
	for z in [-1.5, 1.5]:
		var rail := CSGBox3D.new()
		rail.size = Vector3(4.0, 0.08, 0.06)
		rail.position = Vector3(0, 0.7, z)
		rail.material = _make_mat(VillageColors.WOOD)
		pen.add_child(rail)
	# Mud floor
	var mud := CSGBox3D.new()
	mud.size = Vector3(4.0, 0.05, 3.0)
	mud.position = Vector3(0, 0.03, 0)
	mud.material = _make_mat(VillageColors.WALL_DARK)
	pen.add_child(mud)
	# Small shelter
	var shelter := CSGBox3D.new()
	shelter.size = Vector3(1.5, 1.0, 1.5)
	shelter.position = Vector3(-1.5, 0.5, 0)
	shelter.material = _make_mat(VillageColors.WOOD)
	pen.add_child(shelter)

func build_farmhouse(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 7.0, 6.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 6.0, 3.5, 5.0, VillageColors.WALL_LIGHT, VillageColors.ROOF_BROWN)
	var chimney := CSGBox3D.new()
	chimney.size = Vector3(0.6, 1.5, 0.6)
	chimney.position = Vector3(2.0, 4.5, 0)
	chimney.material = _make_mat(VillageColors.STONE_DARK)
	bld.add_child(chimney)
	# Porch
	var porch := CSGBox3D.new()
	porch.size = Vector3(6.0, 0.15, 1.5)
	porch.position = Vector3(0, 0.08, 3.5)
	porch.material = _make_mat(VillageColors.WOOD)
	bld.add_child(porch)

func build_hay_loft(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 5.0)
	if pos == null: return
	var loft := Node3D.new()
	loft.position = pos
	loft.rotation_degrees.y = _random_rotation()
	parent.add_child(loft)
	var body := CSGBox3D.new()
	body.size = Vector3(5.0, 4.5, 4.0)
	body.position = Vector3(0, 2.25, 0)
	body.material = _make_mat(VillageColors.WOOD)
	body.use_collision = true
	loft.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(5.5, 2.0, 4.5)
	roof.mesh = rm
	roof.position = Vector3(0, 5.5, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	loft.add_child(roof)
	# Loft door (upper)
	var loft_door := CSGBox3D.new()
	loft_door.size = Vector3(1.5, 1.5, 0.1)
	loft_door.position = Vector3(0, 3.5, 2.05)
	loft_door.material = _make_mat(VillageColors.DOOR)
	loft.add_child(loft_door)
	# Hay visible
	var hay := CSGBox3D.new()
	hay.size = Vector3(1.2, 1.0, 0.3)
	hay.position = Vector3(0, 3.5, 2.2)
	hay.material = _make_mat(VillageColors.HAY)
	loft.add_child(hay)

func build_grain_store(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 4.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 4.0, 3.0, 3.5, VillageColors.STONE, VillageColors.ROOF_DARK)
	# Heavy door
	var hdoor := CSGBox3D.new()
	hdoor.size = Vector3(1.5, 2.0, 0.15)
	hdoor.position = Vector3(0, 1.0, 1.8)
	hdoor.material = _make_mat(VillageColors.IRON)
	bld.add_child(hdoor)

func build_water_trough(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 1.5, 1.0)
	if pos == null: return
	var trough := Node3D.new()
	trough.position = pos
	trough.rotation_degrees.y = _random_rotation()
	parent.add_child(trough)
	var body := CSGBox3D.new()
	body.size = Vector3(2.0, 0.5, 0.8)
	body.position = Vector3(0, 0.25, 0)
	body.material = _make_mat(VillageColors.WOOD)
	trough.add_child(body)
	var water := CSGBox3D.new()
	water.size = Vector3(1.8, 0.3, 0.6)
	water.position = Vector3(0, 0.35, 0)
	water.material = _make_mat(VillageColors.WATER)
	trough.add_child(water)
	# Legs
	for x in [-0.8, 0.8]:
		var leg := CSGBox3D.new()
		leg.size = Vector3(0.1, 0.5, 0.8)
		leg.position = Vector3(x, 0.25, 0)
		leg.material = _make_mat(VillageColors.WOOD)
		trough.add_child(leg)

func build_scarecrow(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var sc := Node3D.new()
	sc.position = pos
	sc.rotation_degrees.y = _random_rotation()
	parent.add_child(sc)
	# Pole
	var pole := CSGCylinder3D.new()
	pole.radius = 0.05
	pole.height = 2.5
	pole.sides = 6
	pole.position = Vector3(0, 1.25, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	sc.add_child(pole)
	# Crossbar
	var bar := CSGBox3D.new()
	bar.size = Vector3(1.5, 0.08, 0.08)
	bar.position = Vector3(0, 2.0, 0)
	bar.material = _make_mat(VillageColors.WOOD)
	sc.add_child(bar)
	# Head
	var head := CSGCylinder3D.new()
	head.radius = 0.2
	head.height = 0.3
	head.sides = 8
	head.position = Vector3(0, 2.65, 0)
	head.material = _make_mat(VillageColors.HAY)
	sc.add_child(head)
	# Hat
	var hat := CSGCylinder3D.new()
	hat.radius = 0.3
	hat.height = 0.05
	hat.sides = 8
	hat.position = Vector3(0, 2.85, 0)
	hat.material = _make_mat(VillageColors.ROOF_DARK)
	sc.add_child(hat)

func build_compost_bin(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var bin := CSGBox3D.new()
	bin.size = Vector3(1.5, 1.0, 1.5)
	bin.position = pos + Vector3(0, 0.5, 0)
	bin.material = _make_mat(VillageColors.WOOD)
	parent.add_child(bin)

func build_tool_rack(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.0, 1.0)
	if pos == null: return
	var rack := Node3D.new()
	rack.position = pos
	rack.rotation_degrees.y = _random_rotation()
	parent.add_child(rack)
	# Back board
	var board := CSGBox3D.new()
	board.size = Vector3(1.5, 1.5, 0.1)
	board.position = Vector3(0, 0.75, 0)
	board.material = _make_mat(VillageColors.WOOD)
	rack.add_child(board)
	# Tool handles
	for i in range(3):
		var handle := CSGCylinder3D.new()
		handle.radius = 0.03
		handle.height = 1.2
		handle.sides = 4
		handle.position = Vector3(-0.4 + i * 0.4, 0.6, 0.1)
		handle.rotation_degrees.x = 10
		handle.material = _make_mat(VillageColors.WOOD)
		rack.add_child(handle)
