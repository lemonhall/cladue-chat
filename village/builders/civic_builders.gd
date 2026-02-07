class_name CivicBuilders
extends BaseBuilder

func get_build_configs() -> Array:
	return [
		{"type": "church", "count": 1, "zone": VillageZones.CIVIC, "builder": build_church},
		{"type": "town_hall", "count": 1, "zone": VillageZones.CIVIC, "builder": build_town_hall},
		{"type": "library", "count": 1, "zone": VillageZones.CIVIC, "builder": build_library},
		{"type": "school", "count": 1, "zone": VillageZones.CIVIC, "builder": build_school},
		{"type": "post_office", "count": 1, "zone": VillageZones.CIVIC, "builder": build_post_office},
		{"type": "courthouse", "count": 1, "zone": VillageZones.CIVIC, "builder": build_courthouse},
		{"type": "clock_tower", "count": 1, "zone": VillageZones.TOWN_CENTER, "builder": build_clock_tower},
		{"type": "bulletin_board", "count": 3, "zone": VillageZones.TOWN_CENTER, "builder": build_bulletin_board},
		{"type": "flag_pole", "count": 4, "zone": VillageZones.CIVIC, "builder": build_flag_pole},
		{"type": "notice_post", "count": 4, "zone": VillageZones.MARKET, "builder": build_notice_post},
	]

func build_church(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 7.0, 11.0)
	if pos == null: return
	var church := Node3D.new()
	church.position = pos
	parent.add_child(church)
	var hall := CSGBox3D.new()
	hall.size = Vector3(6.0, 5.0, 10.0)
	hall.position = Vector3(0, 2.5, 0)
	hall.material = _make_mat(VillageColors.CHURCH)
	hall.use_collision = true
	church.add_child(hall)
	var hall_roof := CSGMesh3D.new()
	var hrm := PrismMesh.new()
	hrm.size = Vector3(7.0, 2.5, 11.0)
	hall_roof.mesh = hrm
	hall_roof.position = Vector3(0, 6.25, 0)
	hall_roof.material = _make_mat(VillageColors.ROOF_DARK)
	church.add_child(hall_roof)
	var tower := CSGBox3D.new()
	tower.size = Vector3(3.0, 10.0, 3.0)
	tower.position = Vector3(0, 5.0, -5.5)
	tower.material = _make_mat(VillageColors.CHURCH)
	tower.use_collision = true
	church.add_child(tower)
	var tower_roof := CSGMesh3D.new()
	var trm := PrismMesh.new()
	trm.size = Vector3(3.5, 3.0, 3.5)
	tower_roof.mesh = trm
	tower_roof.position = Vector3(0, 11.5, -5.5)
	tower_roof.material = _make_mat(VillageColors.TOWER_ROOF)
	church.add_child(tower_roof)
	var door := CSGBox3D.new()
	door.size = Vector3(1.2, 2.2, 0.1)
	door.position = Vector3(0, 1.1, 5.05)
	door.material = _make_mat(VillageColors.DOOR)
	church.add_child(door)

func build_town_hall(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 10.0, 8.0)
	if pos == null: return
	var th := Node3D.new()
	th.position = pos
	parent.add_child(th)
	var body := CSGBox3D.new()
	body.size = Vector3(9.0, 5.0, 7.0)
	body.position = Vector3(0, 2.5, 0)
	body.material = _make_mat(VillageColors.STONE)
	body.use_collision = true
	th.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(9.5, 2.5, 7.5)
	roof.mesh = rm
	roof.position = Vector3(0, 6.25, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	th.add_child(roof)
	# Front columns
	for x in [-3.0, -1.0, 1.0, 3.0]:
		var col := CSGCylinder3D.new()
		col.radius = 0.25
		col.height = 4.5
		col.sides = 8
		col.position = Vector3(x, 2.25, 3.8)
		col.material = _make_mat(VillageColors.STONE)
		th.add_child(col)
	# Portico
	var portico := CSGBox3D.new()
	portico.size = Vector3(8.0, 0.3, 2.0)
	portico.position = Vector3(0, 4.65, 4.0)
	portico.material = _make_mat(VillageColors.STONE)
	th.add_child(portico)
	var door := CSGBox3D.new()
	door.size = Vector3(1.5, 2.5, 0.1)
	door.position = Vector3(0, 1.25, 3.55)
	door.material = _make_mat(VillageColors.DOOR)
	th.add_child(door)

func build_library(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 7.0, 6.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, 0.0, 6.0, 4.0, 5.0, VillageColors.WALL_WHITE, VillageColors.ROOF_BROWN)
	# Windows
	for x in [-1.5, 1.5]:
		var win := CSGBox3D.new()
		win.size = Vector3(0.8, 1.2, 0.1)
		win.position = Vector3(x, 2.5, 2.55)
		win.material = _make_mat(VillageColors.GLASS)
		bld.add_child(win)

func build_school(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 8.0, 6.0)
	if pos == null: return
	var bld := _build_simple_building(parent, pos, 0.0, 7.0, 3.5, 5.0, VillageColors.WALL_LIGHT, VillageColors.ROOF_RED)
	# Bell on roof
	var bell_post := CSGBox3D.new()
	bell_post.size = Vector3(0.6, 1.5, 0.6)
	bell_post.position = Vector3(0, 4.5, -2.0)
	bell_post.material = _make_mat(VillageColors.WOOD)
	bld.add_child(bell_post)

func build_post_office(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 5.5, 5.0)
	if pos == null: return
	_build_simple_building(parent, pos, 0.0, 4.5, 3.0, 4.0, VillageColors.WALL_WHITE, VillageColors.ROOF_BROWN)

func build_courthouse(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 9.0, 7.0)
	if pos == null: return
	var ch := Node3D.new()
	ch.position = pos
	parent.add_child(ch)
	var body := CSGBox3D.new()
	body.size = Vector3(8.0, 5.5, 6.0)
	body.position = Vector3(0, 2.75, 0)
	body.material = _make_mat(VillageColors.STONE)
	body.use_collision = true
	ch.add_child(body)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(8.5, 2.0, 6.5)
	roof.mesh = rm
	roof.position = Vector3(0, 6.5, 0)
	roof.material = _make_mat(VillageColors.ROOF_DARK)
	ch.add_child(roof)
	# Front columns
	for x in [-2.5, -0.8, 0.8, 2.5]:
		var col := CSGCylinder3D.new()
		col.radius = 0.3
		col.height = 5.0
		col.sides = 8
		col.position = Vector3(x, 2.5, 3.3)
		col.material = _make_mat(VillageColors.STONE)
		ch.add_child(col)
	# Steps
	var steps := CSGBox3D.new()
	steps.size = Vector3(7.0, 0.5, 2.0)
	steps.position = Vector3(0, 0.25, 4.0)
	steps.material = _make_mat(VillageColors.STONE)
	ch.add_child(steps)
	var door := CSGBox3D.new()
	door.size = Vector3(1.5, 2.5, 0.1)
	door.position = Vector3(0, 1.25, 3.05)
	door.material = _make_mat(VillageColors.DOOR)
	ch.add_child(door)

func build_clock_tower(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 4.0, 4.0)
	if pos == null: return
	var ct := Node3D.new()
	ct.position = pos
	parent.add_child(ct)
	var base := CSGBox3D.new()
	base.size = Vector3(3.0, 8.0, 3.0)
	base.position = Vector3(0, 4.0, 0)
	base.material = _make_mat(VillageColors.STONE)
	base.use_collision = true
	ct.add_child(base)
	# Clock face
	var face := CSGCylinder3D.new()
	face.radius = 0.8
	face.height = 0.1
	face.sides = 16
	face.position = Vector3(0, 7.0, 1.55)
	face.rotation_degrees.x = 90
	face.material = _make_mat(VillageColors.CLOTH_WHITE)
	ct.add_child(face)
	var roof := CSGMesh3D.new()
	var rm := PrismMesh.new()
	rm.size = Vector3(3.5, 2.5, 3.5)
	roof.mesh = rm
	roof.position = Vector3(0, 9.25, 0)
	roof.material = _make_mat(VillageColors.TOWER_ROOF)
	ct.add_child(roof)

func build_bulletin_board(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 2.0, 1.0, 1.0)
	if pos == null: return
	var bb := Node3D.new()
	bb.position = pos
	bb.rotation_degrees.y = _random_rotation()
	parent.add_child(bb)
	# Posts
	for x in [-0.5, 0.5]:
		var post := CSGBox3D.new()
		post.size = Vector3(0.08, 1.8, 0.08)
		post.position = Vector3(x, 0.9, 0)
		post.material = _make_mat(VillageColors.WOOD)
		bb.add_child(post)
	# Board
	var board := CSGBox3D.new()
	board.size = Vector3(1.2, 0.8, 0.06)
	board.position = Vector3(0, 1.4, 0)
	board.material = _make_mat(VillageColors.WOOD)
	bb.add_child(board)
	# Paper
	var paper := CSGBox3D.new()
	paper.size = Vector3(0.4, 0.5, 0.02)
	paper.position = Vector3(0, 1.4, 0.04)
	paper.material = _make_mat(VillageColors.CLOTH_WHITE)
	bb.add_child(paper)

func build_flag_pole(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.5, 1.5, 1.0)
	if pos == null: return
	var fp := Node3D.new()
	fp.position = pos
	parent.add_child(fp)
	var pole := CSGCylinder3D.new()
	pole.radius = 0.05
	pole.height = 5.0
	pole.sides = 6
	pole.position = Vector3(0, 2.5, 0)
	pole.material = _make_mat(VillageColors.WOOD)
	fp.add_child(pole)
	# Flag
	var flag := CSGBox3D.new()
	flag.size = Vector3(1.2, 0.8, 0.03)
	flag.position = Vector3(0.65, 4.6, 0)
	flag.material = _make_mat(VillageColors.CLOTH_RED)
	fp.add_child(flag)

func build_notice_post(parent: Node3D, zone: Rect2) -> void:
	var pos = _try_place(zone, 1.0, 1.0, 1.0)
	if pos == null: return
	var np := Node3D.new()
	np.position = pos
	np.rotation_degrees.y = _random_rotation()
	parent.add_child(np)
	var post := CSGBox3D.new()
	post.size = Vector3(0.12, 2.0, 0.12)
	post.position = Vector3(0, 1.0, 0)
	post.material = _make_mat(VillageColors.WOOD)
	np.add_child(post)
	var sign_board := CSGBox3D.new()
	sign_board.size = Vector3(0.6, 0.4, 0.05)
	sign_board.position = Vector3(0, 1.7, 0.08)
	sign_board.material = _make_mat(VillageColors.WOOD)
	np.add_child(sign_board)
