extends Node3D

# Modular Village Generator — orchestrator
# Preloads all builder modules, collects configs, and calls builders.

const ResidentialScript = preload("res://village/builders/residential_builders.gd")
const FarmScript = preload("res://village/builders/farm_builders.gd")
const MarketScript = preload("res://village/builders/market_builders.gd")
const CivicScript = preload("res://village/builders/civic_builders.gd")
const NobleScript = preload("res://village/builders/noble_builders.gd")
const DefenseScript = preload("res://village/builders/defense_builders.gd")
const WaterfrontScript = preload("res://village/builders/waterfront_builders.gd")
const CraftScript = preload("res://village/builders/craft_builders.gd")
const DecorationScript = preload("res://village/builders/decoration_builders.gd")
const InfrastructureScript = preload("res://village/builders/infrastructure_builders.gd")
const ReligiousScript = preload("res://village/builders/religious_builders.gd")
const EntertainmentScript = preload("res://village/builders/entertainment_builders.gd")

var _ctx: VillageContext

func _ready() -> void:
	_ctx = VillageContext.new()
	_ctx.rng.seed = 42
	_create_ground()
	_create_roads()
	_place_all_buildings()
	_create_trees()
	_create_fences()
	_create_player()

func _create_ground() -> void:
	var ground := CSGBox3D.new()
	ground.name = "Ground"
	ground.size = Vector3(500, 0.2, 500)
	ground.position = Vector3(0, -0.1, 0)
	ground.material = _ctx.make_material(VillageColors.GROUND)
	ground.use_collision = true
	add_child(ground)

func _create_roads() -> void:
	var rp := Node3D.new()
	rp.name = "Roads"
	add_child(rp)
	_add_road(rp, Vector3(0, 0.02, 0), Vector3(460, 0.05, 5))
	_ctx.register_rect(0, 0, 460, 5)
	_add_road(rp, Vector3(0, 0.02, 0), Vector3(5, 0.05, 460))
	_ctx.register_rect(0, 0, 5, 460)
	for sx in [-120.0, 120.0]:
		_add_road(rp, Vector3(sx, 0.02, 0), Vector3(3.5, 0.05, 460))
		_ctx.register_rect(sx, 0, 3.5, 460)
	for sz in [-120.0, 120.0]:
		_add_road(rp, Vector3(0, 0.02, sz), Vector3(460, 0.05, 3.5))
		_ctx.register_rect(0, sz, 460, 3.5)
	var tertiary := [
		{"pos": Vector3(-70, 0.02, 0), "size": Vector3(2.5, 0.05, 240)},
		{"pos": Vector3(70, 0.02, 0), "size": Vector3(2.5, 0.05, 240)},
		{"pos": Vector3(0, 0.02, -70), "size": Vector3(240, 0.05, 2.5)},
		{"pos": Vector3(0, 0.02, 70), "size": Vector3(240, 0.05, 2.5)},
		{"pos": Vector3(-70, 0.02, 145), "size": Vector3(2.5, 0.05, 150)},
		{"pos": Vector3(70, 0.02, -145), "size": Vector3(2.5, 0.05, 150)},
	]
	for t in tertiary:
		_add_road(rp, t["pos"], t["size"])
		_ctx.register_rect(t["pos"].x, t["pos"].z, t["size"].x, t["size"].z)

func _add_road(parent: Node3D, pos: Vector3, sz: Vector3) -> void:
	var r := CSGBox3D.new()
	r.size = sz
	r.position = pos
	r.material = _ctx.make_material(VillageColors.ROAD)
	parent.add_child(r)

func _place_all_buildings() -> void:
	var builder_scripts := [
		ResidentialScript, FarmScript, MarketScript, CivicScript,
		NobleScript, DefenseScript, WaterfrontScript, CraftScript,
		DecorationScript, InfrastructureScript, ReligiousScript, EntertainmentScript,
	]
	for script in builder_scripts:
		var builder: BaseBuilder = script.new(_ctx)
		for cfg in builder.get_build_configs():
			var parent := Node3D.new()
			parent.name = cfg["type"].capitalize() + "s"
			add_child(parent)
			for _i in range(cfg["count"]):
				cfg["builder"].call(parent, cfg["zone"])

func _create_trees() -> void:
	var trees_parent := Node3D.new()
	trees_parent.name = "Trees"
	add_child(trees_parent)
	var placed := 0
	var max_attempts := 600
	var attempts := 0
	while placed < 150 and attempts < max_attempts:
		attempts += 1
		var tx := _ctx.rng.randf_range(-230, 230)
		var tz := _ctx.rng.randf_range(-230, 230)
		if _ctx.is_overlapping(tx, tz, 2.5, 2.5, 1.0):
			continue
		_ctx.register_rect(tx, tz, 2.5, 2.5)
		_build_tree(trees_parent, Vector3(tx, 0, tz))
		placed += 1

func _build_tree(parent: Node3D, pos: Vector3) -> void:
	var tree := Node3D.new()
	tree.position = pos
	tree.rotation_degrees.y = _ctx.rng.randf_range(0, 360)
	parent.add_child(tree)
	var trunk_h := _ctx.rng.randf_range(1.5, 3.0)
	var trunk_r := _ctx.rng.randf_range(0.15, 0.25)
	var trunk := CSGCylinder3D.new()
	trunk.radius = trunk_r
	trunk.height = trunk_h
	trunk.sides = 6
	trunk.position = Vector3(0, trunk_h / 2.0, 0)
	trunk.material = _ctx.make_material(VillageColors.TREE_TRUNK)
	tree.add_child(trunk)
	var layers := _ctx.rng.randi_range(2, 3)
	var leaf_color: Color = VillageColors.TREE_LEAVES if _ctx.rng.randf() > 0.4 else VillageColors.TREE_DARK
	for i in range(layers):
		var cone := CSGCylinder3D.new()
		cone.radius = _ctx.rng.randf_range(1.0, 1.8) - i * 0.3
		cone.height = _ctx.rng.randf_range(1.5, 2.5)
		cone.sides = 6
		cone.cone = true
		cone.position = Vector3(0, trunk_h + i * 1.0 + 0.5, 0)
		cone.material = _ctx.make_material(leaf_color)
		tree.add_child(cone)

func _create_fences() -> void:
	var fences_parent := Node3D.new()
	fences_parent.name = "Fences"
	add_child(fences_parent)
	_build_fence_line(fences_parent, Vector3(-230, 0, -230), Vector3(230, 0, -230), 3.0)
	_build_fence_line(fences_parent, Vector3(-230, 0, 230), Vector3(230, 0, 230), 3.0)
	_build_fence_line(fences_parent, Vector3(-230, 0, -230), Vector3(-230, 0, 230), 3.0)
	_build_fence_line(fences_parent, Vector3(230, 0, -230), Vector3(230, 0, 230), 3.0)

func _build_fence_line(parent: Node3D, from: Vector3, to: Vector3, spacing: float) -> void:
	var direction := (to - from)
	var length := direction.length()
	var dir_norm := direction.normalized()
	var segments := int(length / spacing)
	for i in range(segments + 1):
		var pos := from + dir_norm * (i * spacing)
		var post := CSGBox3D.new()
		post.size = Vector3(0.12, 1.2, 0.12)
		post.position = pos + Vector3(0, 0.6, 0)
		post.material = _ctx.make_material(VillageColors.FENCE)
		parent.add_child(post)
	for i in range(segments):
		var start := from + dir_norm * (i * spacing)
		var mid := start + dir_norm * (spacing / 2.0)
		var rail_size: Vector3
		if abs(dir_norm.x) > abs(dir_norm.z):
			rail_size = Vector3(spacing, 0.08, 0.06)
		else:
			rail_size = Vector3(0.06, 0.08, spacing)
		var rail1 := CSGBox3D.new()
		rail1.size = rail_size
		rail1.position = mid + Vector3(0, 0.35, 0)
		rail1.material = _ctx.make_material(VillageColors.FENCE)
		parent.add_child(rail1)
		var rail2 := CSGBox3D.new()
		rail2.size = rail_size
		rail2.position = mid + Vector3(0, 0.85, 0)
		rail2.material = _ctx.make_material(VillageColors.FENCE)
		parent.add_child(rail2)

func _create_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.position = Vector3(0, 1.0, 5)
	var script := load("res://player.gd")
	player.set_script(script)
	var col := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.35
	capsule.height = 1.8
	col.shape = capsule
	col.position = Vector3(0, 0.9, 0)
	player.add_child(col)
	var cam := Camera3D.new()
	cam.name = "Camera3D"
	cam.position = Vector3(0, 1.6, 0)
	cam.fov = 70.0
	cam.near = 0.1
	cam.far = 800.0
	player.add_child(cam)
	var step_player := AudioStreamPlayer3D.new()
	step_player.name = "StepPlayer"
	step_player.unit_size = 3.0
	step_player.max_db = -6.0
	player.add_child(step_player)
	add_child(player)
