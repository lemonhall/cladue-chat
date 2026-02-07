class_name WaterfrontBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "dock", "count": 2, "zone": VillageZones.WATERFRONT, "builder": build_dock},
		{"type": "bridge", "count": 2, "zone": VillageZones.WATERFRONT, "builder": build_bridge},
		{"type": "pond", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_pond},
		{"type": "pond", "count": 1, "zone": VillageZones.FARM, "builder": build_pond},
		{"type": "lighthouse", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_lighthouse},
		{"type": "boathouse", "count": 2, "zone": VillageZones.WATERFRONT, "builder": build_boathouse},
		{"type": "fishing_hut", "count": 2, "zone": VillageZones.WATERFRONT, "builder": build_fishing_hut},
		{"type": "reed_patch", "count": 4, "zone": VillageZones.WATERFRONT, "builder": build_reed_patch},
		{"type": "stepping_stones", "count": 3, "zone": VillageZones.WATERFRONT, "builder": build_stepping_stones},
		{"type": "water_wheel", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_water_wheel},
		{"type": "canal_lock", "count": 1, "zone": VillageZones.WATERFRONT, "builder": build_canal_lock},
	]

func build_dock(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 8.0, 4.0)
	if pos == null: return
	var dk := Node3D.new()
	dk.position = pos
	dk.rotation_degrees.y = ctx.rng.randf_range(-15, 15)
	parent.add_child(dk)
	var platform := CSGBox3D.new()
	platform.size = Vector3(7.0, 0.2, 3.0)
	platform.position = Vector3(0, 0.6, 0)
	platform.material = _make_mat(VillageColors.BRIDGE_WOOD)
	platform.use_collision = true
	dk.add_child(platform)
	for x in [-2.5, 0.0, 2.5]:
		for z in [-1.0, 1.0]:
			var pil := CSGCylinder3D.new()
			pil.radius = 0.12
			pil.height = 1.2
			pil.sides = 6
			pil.position = Vector3(x, 0.0, z)
			pil.material = _make_mat(VillageColors.WOOD)
			dk.add_child(pil)
	var rail := CSGBox3D.new()
	rail.size = Vector3(7.0, 0.6, 0.08)
	rail.position = Vector3(0, 1.0, 1.5)
	rail.material = _make_mat(VillageColors.WOOD)
	dk.add_child(rail)
	for x_off in [-3.0, 3.0]:
		var bollard := CSGCylinder3D.new()
		bollard.radius = 0.12
		bollard.height = 0.5
		bollard.sides = 6
		bollard.position = Vector3(x_off, 0.95, -1.2)
		bollard.material = _make_mat(VillageColors.WOOD)
		dk.add_child(bollard)

func build_bridge(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 4.0)
	if pos == null: return
	var br := Node3D.new()
	br.position = pos
	br.rotation_degrees.y = ctx.rng.randf_range(0, 180)
	parent.add_child(br)
	var deck := CSGBox3D.new()
	deck.size = Vector3(5.0, 0.3, 3.0)
	deck.position = Vector3(0, 1.0, 0)
	deck.material = _make_mat(VillageColors.BRIDGE_WOOD)
	deck.use_collision = true
	br.add_child(deck)
	var arch_support := CSGBox3D.new()
	arch_support.size = Vector3(4.0, 0.8, 2.0)
	arch_support.position = Vector3(0, 0.4, 0)
	arch_support.material = _make_mat(VillageColors.STONE)
	br.add_child(arch_support)
	for z_off in [-1.5, 1.5]:
		var rail := CSGBox3D.new()
		rail.size = Vector3(5.0, 0.6, 0.08)
		rail.position = Vector3(0, 1.5, z_off)
		rail.material = _make_mat(VillageColors.WOOD)
		br.add_child(rail)

func build_pond(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 10.0)
	if pos == null: return
	var pd := Node3D.new()
	pd.position = pos
	parent.add_child(pd)
	var water := CSGCylinder3D.new()
	water.radius = 4.0
	water.height = 0.1
	water.sides = 16
	water.position = Vector3(0, 0.02, 0)
	water.material = _make_mat(VillageColors.WATER)
	pd.add_child(water)
	for i in range(12):
		var angle := i * (TAU / 12.0)
		var stone := CSGBox3D.new()
		stone.size = Vector3(ctx.rng.randf_range(0.5, 0.9), ctx.rng.randf_range(0.2, 0.4), ctx.rng.randf_range(0.5, 0.9))
		stone.position = Vector3(cos(angle) * 4.2, 0.15, sin(angle) * 4.2)
		stone.rotation_degrees.y = _random_rotation()
		stone.material = _make_mat(VillageColors.STONE)
		pd.add_child(stone)
	for i in range(6):
		var angle := ctx.rng.randf_range(0, TAU)
		var dist := ctx.rng.randf_range(3.0, 4.5)
		var reed := CSGCylinder3D.new()
		reed.radius = 0.03
		reed.height = ctx.rng.randf_range(0.8, 1.5)
		reed.sides = 4
		reed.position = Vector3(cos(angle) * dist, reed.height / 2.0, sin(angle) * dist)
		reed.material = _make_mat(VillageColors.REED)
		pd.add_child(reed)

func build_lighthouse(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 5.0)
	if pos == null: return
	var lh := Node3D.new()
	lh.position = pos
	parent.add_child(lh)
	# Tower
	var tower := CSGCylinder3D.new()
	tower.radius = 1.5
	tower.height = 10.0
	tower.sides = 12
	tower.position = Vector3(0, 5.0, 0)
	tower.material = _make_mat(VillageColors.CLOTH_WHITE)
	tower.use_collision = true
	lh.add_child(tower)
	# Red stripe
	var stripe := CSGCylinder3D.new()
	stripe.radius = 1.55
	stripe.height = 2.0
	stripe.sides = 12
	stripe.position = Vector3(0, 5.0, 0)
	stripe.material = _make_mat(VillageColors.CLOTH_RED)
	lh.add_child(stripe)
	# Lamp room
	var lamp := CSGCylinder3D.new()
	lamp.radius = 1.8
	lamp.height = 1.5
	lamp.sides = 12
	lamp.position = Vector3(0, 10.75, 0)
	lamp.material = _make_mat(VillageColors.GLASS)
	lh.add_child(lamp)
	# Cap
	var cap := CSGCylinder3D.new()
	cap.radius = 2.0
	cap.height = 1.5
	cap.sides = 12
	cap.cone = true
	cap.position = Vector3(0, 12.25, 0)
	cap.material = _make_mat(VillageColors.ROOF_DARK)
	lh.add_child(cap)
	var door := CSGBox3D.new()
	door.size = Vector3(0.8, 1.6, 0.1)
	door.position = Vector3(0, 0.8, 1.55)
	door.material = _make_mat(VillageColors.DOOR)
	lh.add_child(door)

func build_boathouse(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 5.0)
	if pos == null: return
	var bh := _build_simple_building(parent, pos, _random_rotation(), 5.0, 3.0, 4.0, VillageColors.WOOD, VillageColors.ROOF_BROWN)
	# Large front opening
	var opening := CSGBox3D.new()
	opening.size = Vector3(3.0, 2.5, 0.1)
	opening.position = Vector3(0, 1.25, 2.05)
	opening.material = _make_mat(VillageColors.STONE_DARK)
	bh.add_child(opening)

func build_fishing_hut(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 3.5)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, _random_rotation(), 3.0, 2.5, 2.5, VillageColors.WOOD, VillageColors.THATCH)
	# Fishing rod leaning
	var rod := CSGCylinder3D.new()
	rod.radius = 0.02
	rod.height = 2.5
	rod.sides = 4
	rod.position = Vector3(1.8, 1.25, 0)
	rod.rotation_degrees.z = 15
	rod.material = _make_mat(VillageColors.WOOD)
	bld.add_child(rod)

func build_reed_patch(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 3.0, 3.0, 1.0)
	if pos == null: return
	var patch := Node3D.new()
	patch.position = pos
	parent.add_child(patch)
	for i in range(8):
		var angle := ctx.rng.randf_range(0, TAU)
		var dist := ctx.rng.randf_range(0.2, 1.2)
		var reed := CSGCylinder3D.new()
		reed.radius = 0.03
		reed.height = ctx.rng.randf_range(1.0, 2.0)
		reed.sides = 4
		reed.position = Vector3(cos(angle) * dist, reed.height / 2.0, sin(angle) * dist)
		reed.material = _make_mat(VillageColors.REED)
		patch.add_child(reed)

func build_stepping_stones(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 2.0, 1.0)
	if pos == null: return
	var ss := Node3D.new()
	ss.position = pos
	ss.rotation_degrees.y = _random_rotation()
	parent.add_child(ss)
	for i in range(5):
		var stone := CSGCylinder3D.new()
		stone.radius = ctx.rng.randf_range(0.25, 0.4)
		stone.height = 0.1
		stone.sides = 6
		stone.position = Vector3(-1.5 + i * 0.8, 0.05, ctx.rng.randf_range(-0.3, 0.3))
		stone.material = _make_mat(VillageColors.STONE)
		ss.add_child(stone)

func build_water_wheel(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 4.0)
	if pos == null: return
	var ww := Node3D.new()
	ww.position = pos
	parent.add_child(ww)
	# Support structure
	var support := CSGBox3D.new()
	support.size = Vector3(1.0, 3.0, 3.0)
	support.position = Vector3(0, 1.5, 0)
	support.material = _make_mat(VillageColors.WOOD)
	support.use_collision = true
	ww.add_child(support)
	# Wheel (flat cylinder)
	var wheel := CSGCylinder3D.new()
	wheel.radius = 2.0
	wheel.height = 0.3
	wheel.sides = 16
	wheel.position = Vector3(0.7, 2.0, 0)
	wheel.rotation_degrees.z = 90
	wheel.material = _make_mat(VillageColors.WOOD)
	ww.add_child(wheel)
	# Axle
	var axle := CSGCylinder3D.new()
	axle.radius = 0.1
	axle.height = 1.5
	axle.sides = 6
	axle.position = Vector3(0, 2.0, 0)
	axle.rotation_degrees.z = 90
	axle.material = _make_mat(VillageColors.IRON)
	ww.add_child(axle)

func build_canal_lock(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 4.0)
	if pos == null: return
	var cl := Node3D.new()
	cl.position = pos
	cl.rotation_degrees.y = _random_rotation()
	parent.add_child(cl)
	# Walls
	for x in [-2.0, 2.0]:
		var wall := CSGBox3D.new()
		wall.size = Vector3(0.5, 1.5, 4.0)
		wall.position = Vector3(x, 0.75, 0)
		wall.material = _make_mat(VillageColors.STONE)
		wall.use_collision = true
		cl.add_child(wall)
	# Water
	var water := CSGBox3D.new()
	water.size = Vector3(3.5, 0.3, 4.0)
	water.position = Vector3(0, 0.15, 0)
	water.material = _make_mat(VillageColors.WATER)
	cl.add_child(water)
	# Gate mechanism
	var gate := CSGBox3D.new()
	gate.size = Vector3(3.5, 1.5, 0.2)
	gate.position = Vector3(0, 0.75, 2.0)
	gate.material = _make_mat(VillageColors.WOOD)
	cl.add_child(gate)
