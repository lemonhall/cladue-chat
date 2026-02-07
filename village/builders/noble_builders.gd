class_name NobleBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "manor", "count": 2, "zone": VillageZones.NOBLE, "builder": build_manor},
		{"type": "gazebo", "count": 2, "zone": VillageZones.NOBLE, "builder": build_gazebo},
		{"type": "garden_plot", "count": 4, "zone": VillageZones.NOBLE, "builder": build_garden_plot},
		{"type": "hedge_wall", "count": 6, "zone": VillageZones.NOBLE, "builder": build_hedge_wall},
		{"type": "statue_pedestal", "count": 3, "zone": VillageZones.NOBLE, "builder": build_statue_pedestal},
		{"type": "ornamental_tree", "count": 6, "zone": VillageZones.NOBLE, "builder": build_ornamental_tree},
		{"type": "noble_fence", "count": 4, "zone": VillageZones.NOBLE, "builder": build_noble_fence},
		{"type": "garden_bench", "count": 4, "zone": VillageZones.NOBLE, "builder": build_garden_bench},
		{"type": "bird_bath", "count": 2, "zone": VillageZones.NOBLE, "builder": build_bird_bath},
		{"type": "sundial", "count": 1, "zone": VillageZones.NOBLE, "builder": build_sundial},
	]

func build_manor(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 16.0, 10.0)
	if pos == null: return
	var mn := Node3D.new()
	mn.position = pos
	mn.rotation_degrees.y = ctx.rng.randf_range(-15, 15)
	parent.add_child(mn)
	var main_body := CSGBox3D.new()
	main_body.size = Vector3(8.0, 5.0, 7.0)
	main_body.position = Vector3(0, 2.5, 0)
	main_body.material = _make_mat(VillageColors.NOBLE_WALL)
	main_body.use_collision = true
	mn.add_child(main_body)
	var main_roof := CSGMesh3D.new()
	var mrm := PrismMesh.new()
	mrm.size = Vector3(8.5, 2.5, 7.5)
	main_roof.mesh = mrm
	main_roof.position = Vector3(0, 6.25, 0)
	main_roof.material = _make_mat(VillageColors.NOBLE_ROOF)
	mn.add_child(main_roof)
	for side in [-5.5, 5.5]:
		var wing := CSGBox3D.new()
		wing.size = Vector3(4.0, 4.0, 5.0)
		wing.position = Vector3(side, 2.0, 0)
		wing.material = _make_mat(VillageColors.NOBLE_WALL)
		wing.use_collision = true
		mn.add_child(wing)
		var wing_roof := CSGMesh3D.new()
		var wrm := PrismMesh.new()
		wrm.size = Vector3(4.5, 1.8, 5.5)
		wing_roof.mesh = wrm
		wing_roof.position = Vector3(side, 4.9, 0)
		wing_roof.material = _make_mat(VillageColors.NOBLE_ROOF)
		mn.add_child(wing_roof)
	var steps := CSGBox3D.new()
	steps.size = Vector3(3.0, 0.4, 1.5)
	steps.position = Vector3(0, 0.2, 4.0)
	steps.material = _make_mat(VillageColors.STONE)
	mn.add_child(steps)
	var balcony := CSGBox3D.new()
	balcony.size = Vector3(4.0, 0.15, 1.5)
	balcony.position = Vector3(0, 3.5, 3.8)
	balcony.material = _make_mat(VillageColors.STONE)
	mn.add_child(balcony)
	var door := CSGBox3D.new()
	door.size = Vector3(1.5, 2.5, 0.1)
	door.position = Vector3(0, 1.25, 3.55)
	door.material = _make_mat(VillageColors.DOOR)
	mn.add_child(door)

func build_gazebo(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 5.0)
	if pos == null: return
	var gz := Node3D.new()
	gz.position = pos
	parent.add_child(gz)
	# Floor
	var gz_floor := CSGCylinder3D.new()
	gz_floor.radius = 2.0
	gz_floor.height = 0.2
	gz_floor.sides = 8
	gz_floor.position = Vector3(0, 0.1, 0)
	gz_floor.material = _make_mat(VillageColors.STONE)
	gz.add_child(gz_floor)
	# Pillars
	for i in range(6):
		var angle := i * (TAU / 6.0)
		var pillar := CSGCylinder3D.new()
		pillar.radius = 0.12
		pillar.height = 3.0
		pillar.sides = 8
		pillar.position = Vector3(cos(angle) * 1.8, 1.5, sin(angle) * 1.8)
		pillar.material = _make_mat(VillageColors.CLOTH_WHITE)
		gz.add_child(pillar)
	# Roof
	var roof := CSGCylinder3D.new()
	roof.radius = 2.5
	roof.height = 1.5
	roof.sides = 8
	roof.cone = true
	roof.position = Vector3(0, 3.75, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	gz.add_child(roof)

func build_garden_plot(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 3.0, 1.0)
	if pos == null: return
	var gp := Node3D.new()
	gp.position = pos
	gp.rotation_degrees.y = _random_rotation()
	parent.add_child(gp)
	# Soil bed
	var bed := CSGBox3D.new()
	bed.size = Vector3(3.0, 0.2, 2.0)
	bed.position = Vector3(0, 0.1, 0)
	bed.material = _make_mat(VillageColors.WALL_DARK)
	gp.add_child(bed)
	# Border stones
	var border := CSGBox3D.new()
	border.size = Vector3(3.2, 0.3, 0.15)
	border.position = Vector3(0, 0.15, 1.0)
	border.material = _make_mat(VillageColors.STONE)
	gp.add_child(border)
	var border2 := CSGBox3D.new()
	border2.size = Vector3(3.2, 0.3, 0.15)
	border2.position = Vector3(0, 0.15, -1.0)
	border2.material = _make_mat(VillageColors.STONE)
	gp.add_child(border2)
	# Small plants
	for i in range(4):
		var plant := CSGCylinder3D.new()
		plant.radius = 0.2
		plant.height = 0.3
		plant.sides = 6
		plant.cone = true
		plant.position = Vector3(-1.0 + i * 0.7, 0.35, 0)
		plant.material = _make_mat(VillageColors.TREE_LEAVES)
		gp.add_child(plant)

func build_hedge_wall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 1.5, 1.0)
	if pos == null: return
	var hedge := CSGBox3D.new()
	hedge.size = Vector3(4.0, 1.5, 1.0)
	hedge.position = pos + Vector3(0, 0.75, 0)
	hedge.rotation_degrees.y = _random_rotation()
	hedge.material = _make_mat(VillageColors.TREE_DARK)
	parent.add_child(hedge)

func build_statue_pedestal(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0)
	if pos == null: return
	var st := Node3D.new()
	st.position = pos
	parent.add_child(st)
	# Pedestal
	var base := CSGBox3D.new()
	base.size = Vector3(1.2, 1.5, 1.2)
	base.position = Vector3(0, 0.75, 0)
	base.material = _make_mat(VillageColors.STONE)
	base.use_collision = true
	st.add_child(base)
	# Figure (simple cylinder + sphere-like)
	var body := CSGCylinder3D.new()
	body.radius = 0.25
	body.height = 1.5
	body.sides = 8
	body.position = Vector3(0, 2.25, 0)
	body.material = _make_mat(VillageColors.STONE)
	st.add_child(body)
	var head := CSGCylinder3D.new()
	head.radius = 0.2
	head.height = 0.3
	head.sides = 8
	head.position = Vector3(0, 3.15, 0)
	head.material = _make_mat(VillageColors.STONE)
	st.add_child(head)

func build_ornamental_tree(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 2.5, 1.0)
	if pos == null: return
	var tree := Node3D.new()
	tree.position = pos
	parent.add_child(tree)
	var trunk := CSGCylinder3D.new()
	trunk.radius = 0.12
	trunk.height = 2.0
	trunk.sides = 6
	trunk.position = Vector3(0, 1.0, 0)
	trunk.material = _make_mat(VillageColors.TREE_TRUNK)
	tree.add_child(trunk)
	# Round canopy (sphere-like using cylinder)
	var canopy := CSGCylinder3D.new()
	canopy.radius = 1.0
	canopy.height = 1.5
	canopy.sides = 10
	canopy.position = Vector3(0, 2.75, 0)
	canopy.material = _make_mat(VillageColors.TREE_DARK)
	tree.add_child(canopy)

func build_noble_fence(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 1.0, 1.0)
	if pos == null: return
	var fence := Node3D.new()
	fence.position = pos
	fence.rotation_degrees.y = _random_rotation()
	parent.add_child(fence)
	# Posts with finials
	for i in range(5):
		var post := CSGBox3D.new()
		post.size = Vector3(0.1, 1.5, 0.1)
		post.position = Vector3(-2.0 + i * 1.0, 0.75, 0)
		post.material = _make_mat(VillageColors.IRON)
		fence.add_child(post)
	# Rails
	for y in [0.4, 0.9]:
		var rail := CSGBox3D.new()
		rail.size = Vector3(4.0, 0.05, 0.05)
		rail.position = Vector3(0, y, 0)
		rail.material = _make_mat(VillageColors.IRON)
		fence.add_child(rail)

func build_garden_bench(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.5, 1.5, 1.0)
	if pos == null: return
	var bench := Node3D.new()
	bench.position = pos
	bench.rotation_degrees.y = _random_rotation()
	parent.add_child(bench)
	var seat := CSGBox3D.new()
	seat.size = Vector3(1.8, 0.08, 0.5)
	seat.position = Vector3(0, 0.45, 0)
	seat.material = _make_mat(VillageColors.CLOTH_WHITE)
	bench.add_child(seat)
	var back := CSGBox3D.new()
	back.size = Vector3(1.8, 0.6, 0.06)
	back.position = Vector3(0, 0.75, -0.22)
	back.material = _make_mat(VillageColors.CLOTH_WHITE)
	bench.add_child(back)
	for x in [-0.7, 0.7]:
		var leg := CSGBox3D.new()
		leg.size = Vector3(0.08, 0.45, 0.5)
		leg.position = Vector3(x, 0.225, 0)
		leg.material = _make_mat(VillageColors.IRON)
		bench.add_child(leg)

func build_bird_bath(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var bb := Node3D.new()
	bb.position = pos
	parent.add_child(bb)
	var pedestal := CSGCylinder3D.new()
	pedestal.radius = 0.2
	pedestal.height = 1.0
	pedestal.sides = 8
	pedestal.position = Vector3(0, 0.5, 0)
	pedestal.material = _make_mat(VillageColors.STONE)
	bb.add_child(pedestal)
	var basin := CSGCylinder3D.new()
	basin.radius = 0.5
	basin.height = 0.15
	basin.sides = 12
	basin.position = Vector3(0, 1.08, 0)
	basin.material = _make_mat(VillageColors.STONE)
	bb.add_child(basin)
	var water := CSGCylinder3D.new()
	water.radius = 0.4
	water.height = 0.08
	water.sides = 12
	water.position = Vector3(0, 1.19, 0)
	water.material = _make_mat(VillageColors.WATER)
	bb.add_child(water)

func build_sundial(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5)
	if pos == null: return
	var sd := Node3D.new()
	sd.position = pos
	parent.add_child(sd)
	var pedestal := CSGCylinder3D.new()
	pedestal.radius = 0.3
	pedestal.height = 1.0
	pedestal.sides = 8
	pedestal.position = Vector3(0, 0.5, 0)
	pedestal.material = _make_mat(VillageColors.STONE)
	sd.add_child(pedestal)
	var face := CSGCylinder3D.new()
	face.radius = 0.5
	face.height = 0.08
	face.sides = 16
	face.position = Vector3(0, 1.04, 0)
	face.material = _make_mat(VillageColors.STONE)
	sd.add_child(face)
	# Gnomon
	var gnomon := CSGBox3D.new()
	gnomon.size = Vector3(0.03, 0.4, 0.03)
	gnomon.position = Vector3(0, 1.28, 0)
	gnomon.rotation_degrees.z = 20
	gnomon.material = _make_mat(VillageColors.IRON)
	sd.add_child(gnomon)
