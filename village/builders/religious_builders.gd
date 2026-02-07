class_name ReligiousBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "chapel", "count": 1, "zone": VillageZones.NOBLE, "builder": build_chapel},
		{"type": "chapel", "count": 1, "zone": VillageZones.CIVIC, "builder": build_chapel},
		{"type": "shrine", "count": 4, "zone": VillageZones.FULL_VILLAGE, "builder": build_shrine},
		{"type": "cemetery_fence", "count": 2, "zone": VillageZones.CIVIC, "builder": build_cemetery_fence},
		{"type": "gravestone", "count": 8, "zone": VillageZones.CIVIC, "builder": build_gravestone},
		{"type": "prayer_stone", "count": 3, "zone": VillageZones.NOBLE, "builder": build_prayer_stone},
		{"type": "offering_table", "count": 2, "zone": VillageZones.CIVIC, "builder": build_offering_table},
		{"type": "monastery_wall", "count": 2, "zone": VillageZones.CIVIC, "builder": build_monastery_wall},
	]

func build_chapel(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.0, 6.0)
	if pos == null: return
	var ch := Node3D.new()
	ch.position = pos
	ch.rotation_degrees.y = ctx.rng.randf_range(-10, 10)
	parent.add_child(ch)
	var body := CSGBox3D.new()
	body.size = Vector3(4.0, 3.5, 5.0)
	body.position = Vector3(0, 1.75, 0)
	body.material = _make_mat(VillageColors.CHURCH)
	body.use_collision = true
	ch.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(4.5, 1.5, 5.5)
	roof.mesh = rm
	roof.position = Vector3(0, 4.25, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	ch.add_child(roof)
	var bell_tower := CSGBox3D.new()
	bell_tower.size = Vector3(1.2, 3.0, 1.2)
	bell_tower.position = Vector3(0, 4.5, -2.0)
	bell_tower.material = _make_mat(VillageColors.CHURCH)
	ch.add_child(bell_tower)
	var bell_roof := CSGMesh3D.new()
	var brm := PrismMesh.new()
	brm.size = Vector3(1.5, 1.0, 1.5)
	bell_roof.mesh = brm
	bell_roof.position = Vector3(0, 6.5, -2.0)
	bell_roof.material = _make_mat(VillageColors.TOWER_ROOF)
	ch.add_child(bell_roof)
	var cross_v := CSGBox3D.new()
	cross_v.size = Vector3(0.1, 0.8, 0.1)
	cross_v.position = Vector3(0, 7.4, -2.0)
	cross_v.material = _make_mat(VillageColors.IRON)
	ch.add_child(cross_v)
	var cross_h := CSGBox3D.new()
	cross_h.size = Vector3(0.5, 0.1, 0.1)
	cross_h.position = Vector3(0, 7.5, -2.0)
	cross_h.material = _make_mat(VillageColors.IRON)
	ch.add_child(cross_h)
	var door := CSGBox3D.new()
	door.size = Vector3(0.9, 1.8, 0.1)
	door.position = Vector3(0, 0.9, 2.55)
	door.material = _make_mat(VillageColors.DOOR)
	ch.add_child(door)

func build_shrine(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 2.0, 1.0)
	if pos == null: return
	var sh := Node3D.new()
	sh.position = pos
	sh.rotation_degrees.y = _random_rotation()
	parent.add_child(sh)
	# Base
	var base := CSGBox3D.new()
	base.size = Vector3(1.2, 0.4, 1.2)
	base.position = Vector3(0, 0.2, 0)
	base.material = _make_mat(VillageColors.STONE)
	sh.add_child(base)
	# Pillar
	var pillar := CSGBox3D.new()
	pillar.size = Vector3(0.6, 1.5, 0.6)
	pillar.position = Vector3(0, 1.15, 0)
	pillar.material = _make_mat(VillageColors.STONE)
	sh.add_child(pillar)
	# Small roof
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(1.5, 0.6, 1.5)
	roof.mesh = rm
	roof.position = Vector3(0, 2.2, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	sh.add_child(roof)

func build_cemetery_fence(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 6.0, 1.0, 1.0)
	if pos == null: return
	var fence := Node3D.new()
	fence.position = pos
	fence.rotation_degrees.y = _random_rotation()
	parent.add_child(fence)
	for i in range(6):
		var post := CSGBox3D.new()
		post.size = Vector3(0.08, 1.2, 0.08)
		post.position = Vector3(-2.5 + i * 1.0, 0.6, 0)
		post.material = _make_mat(VillageColors.IRON)
		fence.add_child(post)
	var rail := CSGBox3D.new()
	rail.size = Vector3(5.0, 0.05, 0.05)
	rail.position = Vector3(0, 0.9, 0)
	rail.material = _make_mat(VillageColors.IRON)
	fence.add_child(rail)

func build_gravestone(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var gs := CSGBox3D.new()
	gs.size = Vector3(0.5, ctx.rng.randf_range(0.6, 1.0), 0.12)
	gs.position = pos + Vector3(0, gs.size.y / 2.0, 0)
	gs.rotation_degrees.y = ctx.rng.randf_range(-10, 10)
	gs.material = _make_mat(VillageColors.STONE)
	parent.add_child(gs)

func build_prayer_stone(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var ps := Node3D.new()
	ps.position = pos
	parent.add_child(ps)
	var stone := CSGBox3D.new()
	stone.size = Vector3(0.8, 0.5, 0.8)
	stone.position = Vector3(0, 0.25, 0)
	stone.material = _make_mat(VillageColors.STONE)
	ps.add_child(stone)
	# Small cross
	var cv := CSGBox3D.new()
	cv.size = Vector3(0.06, 0.4, 0.06)
	cv.position = Vector3(0, 0.7, 0)
	cv.material = _make_mat(VillageColors.IRON)
	ps.add_child(cv)
	var ch := CSGBox3D.new()
	ch.size = Vector3(0.25, 0.06, 0.06)
	ch.position = Vector3(0, 0.8, 0)
	ch.material = _make_mat(VillageColors.IRON)
	ps.add_child(ch)

func build_offering_table(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.5, 1.0)
	if pos == null: return
	var ot := Node3D.new()
	ot.position = pos
	ot.rotation_degrees.y = _random_rotation()
	parent.add_child(ot)
	var table := CSGBox3D.new()
	table.size = Vector3(1.5, 0.1, 0.8)
	table.position = Vector3(0, 0.8, 0)
	table.material = _make_mat(VillageColors.STONE)
	ot.add_child(table)
	# Legs
	for x in [-0.6, 0.6]:
		var leg := CSGBox3D.new()
		leg.size = Vector3(0.15, 0.8, 0.6)
		leg.position = Vector3(x, 0.4, 0)
		leg.material = _make_mat(VillageColors.STONE)
		ot.add_child(leg)
	# Offering items
	var bowl := CSGCylinder3D.new()
	bowl.radius = 0.15
	bowl.height = 0.1
	bowl.sides = 8
	bowl.position = Vector3(0, 0.9, 0)
	bowl.material = _make_mat(VillageColors.GOLD)
	ot.add_child(bowl)

func build_monastery_wall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 8.0, 1.5, 1.0)
	if pos == null: return
	var wall := CSGBox3D.new()
	wall.size = Vector3(7.0, 3.0, 0.8)
	wall.position = pos + Vector3(0, 1.5, 0)
	wall.rotation_degrees.y = _random_rotation()
	wall.material = _make_mat(VillageColors.STONE)
	wall.use_collision = true
	parent.add_child(wall)
