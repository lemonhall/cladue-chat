class_name VillageContext
extends RefCounted

var rng := RandomNumberGenerator.new()
var _occupied_rects: Array[Rect2] = []

func make_material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.85
	if color.a < 1.0:
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	return mat

func register_rect(cx: float, cz: float, w: float, d: float) -> void:
	_occupied_rects.append(Rect2(cx - w / 2.0, cz - d / 2.0, w, d))

func is_overlapping(cx: float, cz: float, w: float, d: float, margin: float = 2.0) -> bool:
	var test := Rect2(cx - w / 2.0 - margin, cz - d / 2.0 - margin, w + margin * 2, d + margin * 2)
	for r in _occupied_rects:
		if test.intersects(r):
			return true
	return false

func try_place_in_zone(zone: Rect2, w: float, d: float, margin: float = 2.0, max_tries: int = 50) -> Variant:
	for _i in range(max_tries):
		var cx := rng.randf_range(zone.position.x + w / 2.0 + margin, zone.position.x + zone.size.x - w / 2.0 - margin)
		var cz := rng.randf_range(zone.position.y + d / 2.0 + margin, zone.position.y + zone.size.y - d / 2.0 - margin)
		if not is_overlapping(cx, cz, w, d, margin):
			register_rect(cx, cz, w, d)
			return Vector3(cx, 0, cz)
	return null
