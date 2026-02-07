class_name DecorationBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "lamp", "count": 20, "zone": VillageZones.FULL_VILLAGE, "builder": build_lamp},
		{"type": "bench", "count": 4, "zone": VillageZones.TOWN_CENTER, "builder": build_bench},
		{"type": "bench", "count": 4, "zone": VillageZones.CIVIC, "builder": build_bench},
		{"type": "bench", "count": 4, "zone": VillageZones.NOBLE, "builder": build_bench},
		{"type": "cart", "count": 2, "zone": VillageZones.FARM, "builder": build_cart},
		{"type": "cart", "count": 2, "zone": VillageZones.MARKET, "builder": build_cart},
		{"type": "haybale", "count": 8, "zone": VillageZones.FARM, "builder": build_haybale},
		{"type": "barrel", "count": 5, "zone": VillageZones.MARKET, "builder": build_barrel},
		{"type": "barrel", "count": 5, "zone": VillageZones.WATERFRONT, "builder": build_barrel},
		{"type": "crate_stack", "count": 4, "zone": VillageZones.MARKET, "builder": build_crate_stack},
		{"type": "crate_stack", "count": 4, "zone": VillageZones.WATERFRONT, "builder": build_crate_stack},
		{"type": "flower_pot", "count": 5, "zone": VillageZones.NOBLE, "builder": build_flower_pot},
		{"type": "flower_pot", "count": 5, "zone": VillageZones.CIVIC, "builder": build_flower_pot},
		{"type": "hanging_sign", "count": 8, "zone": VillageZones.MARKET, "builder": build_hanging_sign},
		{"type": "banner", "count": 3, "zone": VillageZones.CIVIC, "builder": build_banner},
		{"type": "banner", "count": 3, "zone": VillageZones.DEFENSE, "builder": build_banner},
		{"type": "rain_barrel", "count": 6, "zone": VillageZones.FULL_VILLAGE, "builder": build_rain_barrel},
		{"type": "wood_pile", "count": 4, "zone": VillageZones.RESIDENTIAL_W, "builder": build_wood_pile},
		{"type": "wood_pile", "count": 4, "zone": VillageZones.RESIDENTIAL_E, "builder": build_wood_pile},
		{"type": "stone_pile", "count": 4, "zone": VillageZones.DEFENSE, "builder": build_stone_pile},
		{"type": "bucket", "count": 6, "zone": VillageZones.FULL_VILLAGE, "builder": build_bucket},
		{"type": "ladder", "count": 4, "zone": VillageZones.FULL_VILLAGE, "builder": build_ladder},
		{"type": "wheelbarrow", "count": 4, "zone": VillageZones.FARM, "builder": build_wheelbarrow},
		{"type": "clothesline", "count": 4, "zone": VillageZones.RESIDENTIAL_W, "builder": build_clothesline},
	]

func build_lamp(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var lamp := Node3D.new()
	lamp.position = pos
	parent.add_child(lamp)
	var pole := CSGCylinder3D.new()
	pole.radius = 0.06
	pole.height = 3.5
	pole.sides = 6
	pole.position = Vector3(0, 1.75, 0)
	pole.material = _make_mat(VillageColors.IRON)
	lamp.add_child(pole)
	var lantern := CSGBox3D.new()
	lantern.size = Vector3(0.3, 0.4, 0.3)
	lantern.position = Vector3(0, 3.7, 0)
	lantern.material = _make_mat(VillageColors.YELLOW_LIGHT)
	lamp.add_child(lantern)
	var cap := CSGBox3D.new()
	cap.size = Vector3(0.4, 0.06, 0.4)
	cap.position = Vector3(0, 3.93, 0)
	cap.material = _make_mat(VillageColors.IRON)
	lamp.add_child(cap)

func build_bench(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.0, 1.0)
	if pos == null: return
	var bench := Node3D.new()
	bench.position = pos
	bench.rotation_degrees.y = _random_rotation()
	parent.add_child(bench)
	var seat := CSGBox3D.new()
	seat.size = Vector3(1.5, 0.08, 0.5)
	seat.position = Vector3(0, 0.45, 0)
	seat.material = _make_mat(VillageColors.WOOD)
	bench.add_child(seat)
	var back := CSGBox3D.new()
	back.size = Vector3(1.5, 0.5, 0.06)
	back.position = Vector3(0, 0.7, -0.22)
	back.material = _make_mat(VillageColors.WOOD)
	bench.add_child(back)
	for x_off in [-0.6, 0.6]:
		var leg := CSGBox3D.new()
		leg.size = Vector3(0.06, 0.45, 0.4)
		leg.position = Vector3(x_off, 0.225, 0)
		leg.material = _make_mat(VillageColors.IRON)
		bench.add_child(leg)

func build_cart(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 2.5, 1.0)
	if pos == null: return
	var cart := Node3D.new()
	cart.position = pos
	cart.rotation_degrees.y = _random_rotation()
	parent.add_child(cart)
	var body := CSGBox3D.new()
	body.size = Vector3(2.5, 0.8, 1.5)
	body.position = Vector3(0, 0.7, 0)
	body.material = _make_mat(VillageColors.CART)
	cart.add_child(body)
	for z_off in [-0.9, 0.9]:
		var wheel := CSGCylinder3D.new()
		wheel.radius = 0.4
		wheel.height = 0.1
		wheel.sides = 10
		wheel.position = Vector3(-0.5, 0.4, z_off)
		wheel.rotation_degrees.x = 90
		wheel.material = _make_mat(VillageColors.WOOD)
		cart.add_child(wheel)
	var handle := CSGBox3D.new()
	handle.size = Vector3(1.5, 0.08, 0.08)
	handle.position = Vector3(1.8, 0.6, 0)
	handle.material = _make_mat(VillageColors.WOOD)
	cart.add_child(handle)

func build_haybale(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var hb := CSGCylinder3D.new()
	hb.radius = 0.6
	hb.height = 1.2
	hb.sides = 10
	hb.position = pos + Vector3(0, 0.6, 0)
	hb.rotation_degrees.z = 90
	hb.material = _make_mat(VillageColors.HAY)
	parent.add_child(hb)

func build_barrel(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var barrel := CSGCylinder3D.new()
	barrel.radius = 0.4
	barrel.height = 0.9
	barrel.sides = 8
	barrel.position = pos + Vector3(0, 0.45, 0)
	barrel.material = _make_mat(VillageColors.WOOD)
	parent.add_child(barrel)

func build_crate_stack(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var stack := Node3D.new()
	stack.position = pos
	stack.rotation_degrees.y = _random_rotation()
	parent.add_child(stack)
	var c1 := CSGBox3D.new()
	c1.size = Vector3(0.8, 0.6, 0.8)
	c1.position = Vector3(0, 0.3, 0)
	c1.material = _make_mat(VillageColors.WOOD)
	stack.add_child(c1)
	var c2 := CSGBox3D.new()
	c2.size = Vector3(0.7, 0.5, 0.7)
	c2.position = Vector3(0.1, 0.85, 0.05)
	c2.rotation_degrees.y = 15
	c2.material = _make_mat(VillageColors.WOOD)
	stack.add_child(c2)

func build_flower_pot(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var fp := Node3D.new()
	fp.position = pos
	parent.add_child(fp)
	var pot := CSGCylinder3D.new()
	pot.radius = 0.25
	pot.height = 0.35
	pot.sides = 8
	pot.position = Vector3(0, 0.175, 0)
	pot.material = _make_mat(VillageColors.CLAY)
	fp.add_child(pot)
	var flower := CSGCylinder3D.new()
	flower.radius = 0.2
	flower.height = 0.25
	flower.sides = 6
	flower.position = Vector3(0, 0.475, 0)
	var colors := [VillageColors.CLOTH_RED, VillageColors.YELLOW_LIGHT, VillageColors.PURPLE, VillageColors.AWNING2]
	flower.material = _make_mat(colors[ctx.rng.randi() % colors.size()])
	fp.add_child(flower)

func build_hanging_sign(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.0, 1.0)
	if pos == null: return
	var hs := Node3D.new()
	hs.position = pos
	hs.rotation_degrees.y = _random_rotation()
	parent.add_child(hs)
	var pole := CSGCylinder3D.new()
	pole.radius = 0.04
	pole.height = 3.0
	pole.sides = 6
	pole.position = Vector3(0, 1.5, 0)
	pole.material = _make_mat(VillageColors.IRON)
	hs.add_child(pole)
	var arm := CSGBox3D.new()
	arm.size = Vector3(1.0, 0.06, 0.06)
	arm.position = Vector3(0.5, 2.8, 0)
	arm.material = _make_mat(VillageColors.IRON)
	hs.add_child(arm)
	var sign_board := CSGBox3D.new()
	sign_board.size = Vector3(0.7, 0.5, 0.05)
	sign_board.position = Vector3(0.8, 2.4, 0)
	sign_board.material = _make_mat(VillageColors.WOOD)
	hs.add_child(sign_board)

func build_banner(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var bn := Node3D.new()
	bn.position = pos
	parent.add_child(bn)
	var pole := CSGCylinder3D.new()
	pole.radius = 0.05
	pole.height = 4.0
	pole.sides = 6
	pole.position = Vector3(0, 2.0, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	bn.add_child(pole)
	var flag := CSGBox3D.new()
	flag.size = Vector3(0.8, 1.2, 0.03)
	flag.position = Vector3(0.45, 3.4, 0)
	var colors := [VillageColors.CLOTH_RED, VillageColors.CLOTH_BLUE, VillageColors.GOLD]
	flag.material = _make_mat(colors[ctx.rng.randi() % colors.size()])
	bn.add_child(flag)

func build_rain_barrel(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var rb := CSGCylinder3D.new()
	rb.radius = 0.4
	rb.height = 0.8
	rb.sides = 8
	rb.position = pos + Vector3(0, 0.4, 0)
	rb.material = _make_mat(VillageColors.WOOD)
	parent.add_child(rb)

func build_wood_pile(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.5, 1.0)
	if pos == null: return
	var pile := CSGBox3D.new()
	pile.size = Vector3(1.5, 0.8, 0.8)
	pile.position = pos + Vector3(0, 0.4, 0)
	pile.rotation_degrees.y = _random_rotation()
	pile.material = _make_mat(VillageColors.WOOD)
	parent.add_child(pile)

func build_stone_pile(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var pile := Node3D.new()
	pile.position = pos
	parent.add_child(pile)
	for i in range(4):
		var stone := CSGBox3D.new()
		stone.size = Vector3(ctx.rng.randf_range(0.3, 0.6), ctx.rng.randf_range(0.2, 0.4), ctx.rng.randf_range(0.3, 0.6))
		stone.position = Vector3(ctx.rng.randf_range(-0.4, 0.4), 0.2 + i * 0.15, ctx.rng.randf_range(-0.4, 0.4))
		stone.material = _make_mat(VillageColors.STONE)
		pile.add_child(stone)

func build_bucket(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var bucket := CSGCylinder3D.new()
	bucket.radius = 0.2
	bucket.height = 0.3
	bucket.sides = 8
	bucket.position = pos + Vector3(0, 0.15, 0)
	bucket.material = _make_mat(VillageColors.WOOD)
	parent.add_child(bucket)

func build_ladder(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.0, 1.0)
	if pos == null: return
	var lad := Node3D.new()
	lad.position = pos
	lad.rotation_degrees.y = _random_rotation()
	lad.rotation_degrees.z = 15
	parent.add_child(lad)
	for x in [-0.25, 0.25]:
		var rail := CSGBox3D.new()
		rail.size = Vector3(0.06, 2.5, 0.06)
		rail.position = Vector3(x, 1.25, 0)
		rail.material = _make_mat(VillageColors.WOOD)
		lad.add_child(rail)
	for i in range(5):
		var rung := CSGBox3D.new()
		rung.size = Vector3(0.5, 0.05, 0.05)
		rung.position = Vector3(0, 0.3 + i * 0.5, 0)
		rung.material = _make_mat(VillageColors.WOOD)
		lad.add_child(rung)

func build_wheelbarrow(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 1.5, 1.0)
	if pos == null: return
	var wb := Node3D.new()
	wb.position = pos
	wb.rotation_degrees.y = _random_rotation()
	parent.add_child(wb)
	var body := CSGBox3D.new()
	body.size = Vector3(1.0, 0.4, 0.7)
	body.position = Vector3(0, 0.4, 0)
	body.material = _make_mat(VillageColors.WOOD)
	wb.add_child(body)
	var wheel := CSGCylinder3D.new()
	wheel.radius = 0.25
	wheel.height = 0.08
	wheel.sides = 8
	wheel.position = Vector3(0.7, 0.25, 0)
	wheel.rotation_degrees.z = 90
	wheel.material = _make_mat(VillageColors.IRON)
	wb.add_child(wheel)
	# Handles
	for z in [-0.3, 0.3]:
		var handle := CSGBox3D.new()
		handle.size = Vector3(0.8, 0.05, 0.05)
		handle.position = Vector3(-0.8, 0.35, z)
		handle.material = _make_mat(VillageColors.WOOD)
		wb.add_child(handle)

func build_clothesline(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 1.5, 1.0)
	if pos == null: return
	var cl := Node3D.new()
	cl.position = pos
	cl.rotation_degrees.y = _random_rotation()
	parent.add_child(cl)
	# Posts
	for x in [-1.5, 1.5]:
		var post := CSGCylinder3D.new()
		post.radius = 0.04
		post.height = 2.0
		post.sides = 6
		post.position = Vector3(x, 1.0, 0)
		post.material = _make_mat(VillageColors.WOOD)
		cl.add_child(post)
	# Line
	var line := CSGBox3D.new()
	line.size = Vector3(3.0, 0.02, 0.02)
	line.position = Vector3(0, 1.9, 0)
	line.material = _make_mat(VillageColors.CLOTH_WHITE)
	cl.add_child(line)
	# Hanging cloth
	for i in range(3):
		var cloth := CSGBox3D.new()
		cloth.size = Vector3(0.5, 0.6, 0.02)
		cloth.position = Vector3(-0.8 + i * 0.8, 1.5, 0)
		var colors := [VillageColors.CLOTH_WHITE, VillageColors.CLOTH_RED, VillageColors.CLOTH_BLUE]
		cloth.material = _make_mat(colors[i])
		cl.add_child(cloth)
