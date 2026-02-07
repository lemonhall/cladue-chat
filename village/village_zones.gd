class_name VillageZones
extends RefCounted

# Row 0 (North): z = 70..220
# Row 1 (Center): z = -60..60
# Row 2 (South): z = -220..-70

const FARM := Rect2(-220, 70, 150, 150)
const CIVIC := Rect2(-60, 70, 120, 150)
const WATERFRONT := Rect2(70, 70, 150, 150)
const RESIDENTIAL_W := Rect2(-220, -60, 150, 120)
const TOWN_CENTER := Rect2(-60, -60, 120, 120)
const MARKET := Rect2(70, -60, 150, 120)
const RESIDENTIAL_E := Rect2(-220, -220, 150, 150)
const NOBLE := Rect2(-60, -220, 120, 150)
const DEFENSE := Rect2(70, -220, 150, 150)

# Watchtower corner zones (larger to ensure placement succeeds)
const WATCHTOWER_NW := Rect2(-225, 195, 40, 35)
const WATCHTOWER_NE := Rect2(185, 195, 40, 35)
const WATCHTOWER_SW := Rect2(-225, -230, 40, 35)
const WATCHTOWER_SE := Rect2(185, -230, 40, 35)

# Full village zone for scattered decorations
const FULL_VILLAGE := Rect2(-220, -220, 440, 440)
