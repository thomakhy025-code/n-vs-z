extends RefCounted
class_name Armory

const DRAW_COST := 200
const COIN_CAP := 20000000
const DUPLICATE_COINS := 5000

const SKILLS := {
	"en": {"name": "Enhancement", "element": "fire", "power": 0.0, "aim": false},
	"fire_self": {"name": "Fire self-explosion", "element": "fire", "power": 400.0, "aim": false},
	"fire_dash": {"name": "Fire dash", "element": "fire", "power": 320.0, "aim": false},
	"fz": {"name": "Freezing", "element": "ice", "power": 40.0, "aim": false},
	"ice_blade": {"name": "Large iced sword", "element": "ice", "power": 0.0, "aim": false},
	"ls": {"name": "Light smashing", "element": "lightning", "power": 320.0, "aim": false},
	"lightning_guard": {"name": "Lightning defend", "element": "lightning", "power": 160.0, "aim": false},
	"dark_team": {"name": "Darkness team", "element": "dark", "power": 0.0, "aim": false},
	"dark_turn": {"name": "Turn an enemy", "element": "dark", "power": 0.0, "aim": false},
	"ex": {"name": "Explosion", "element": "fire", "power": 400.0, "aim": true},
	"fire_length": {"name": "Fire length", "element": "fire", "power": 320.0, "aim": false},
	"fire_tornado": {"name": "Fire tornado", "element": "fire", "power": 160.0, "aim": false},
	"blizzard": {"name": "Blizzard", "element": "ice", "power": 160.0, "aim": false},
	"ice_castle": {"name": "Ice castle", "element": "ice", "power": 0.0, "aim": false},
	"storm": {"name": "Storm", "element": "lightning", "power": 320.0, "aim": false},
	"lightning_ball": {"name": "Lightning ball", "element": "lightning", "power": 160.0, "aim": false},
	"dark_ball": {"name": "Dark ball", "element": "dark", "power": 320.0, "aim": false},
	"dark_blood": {"name": "Additional darkness blood", "element": "dark", "power": 160.0, "aim": false},
	"fire_shot": {"name": "Fire shot", "element": "fire", "power": 320.0, "aim": false},
	"fire_burst": {"name": "Fire burst", "element": "fire", "power": 160.0, "aim": true},
	"ice_shot": {"name": "Ice shot", "element": "ice", "power": 320.0, "aim": false},
	"ice_rain": {"name": "Freezing shot", "element": "ice", "power": 160.0, "aim": true},
	"lightning_shot": {"name": "Lightning shot", "element": "lightning", "power": 320.0, "aim": false},
	"lightning_field": {"name": "Lightning arrow", "element": "lightning", "power": 0.0, "aim": true},
	"dark_shot": {"name": "Dark shot", "element": "dark", "power": 320.0, "aim": false},
	"dark_magnet": {"name": "Darkness magnet", "element": "dark", "power": 160.0, "aim": false},
}

const WEAPONS := [
	{"id": "fire_sword", "name": "Fire sword", "family": "sword", "element": "fire", "skills": ["en", "fire_self", "fire_dash"]},
	{"id": "ice_sword", "name": "Ice sword", "family": "sword", "element": "ice", "skills": ["fz", "ice_blade"]},
	{"id": "lightning_sword", "name": "Lightning sword", "family": "sword", "element": "lightning", "skills": ["ls", "lightning_guard"]},
	{"id": "dark_sword", "name": "Darkness sword", "family": "sword", "element": "dark", "skills": ["dark_team", "dark_turn"]},
	{"id": "fire_wand", "name": "Fire wand", "family": "wand", "element": "fire", "skills": ["ex", "fire_length", "fire_tornado"]},
	{"id": "ice_wand", "name": "Ice wand", "family": "wand", "element": "ice", "skills": ["blizzard", "ice_castle"]},
	{"id": "lightning_wand", "name": "Lightning wand", "family": "wand", "element": "lightning", "skills": ["storm", "lightning_ball"]},
	{"id": "dark_wand", "name": "Darkness wand", "family": "wand", "element": "dark", "skills": ["dark_ball", "dark_blood"]},
	{"id": "fire_bow", "name": "Fire bow", "family": "bow", "element": "fire", "skills": ["fire_shot", "fire_burst"]},
	{"id": "ice_bow", "name": "Ice bow", "family": "bow", "element": "ice", "skills": ["ice_shot", "ice_rain"]},
	{"id": "lightning_bow", "name": "Lightning bow", "family": "bow", "element": "lightning", "skills": ["lightning_shot", "lightning_field"]},
	{"id": "dark_bow", "name": "Darkness bow", "family": "bow", "element": "dark", "skills": ["dark_shot", "dark_magnet"]},
]

const NORMAL_SKINS := ["hero", "hero_school", "hero_nc"]
const BEAUTY_SKINS := ["hero_festival", "hero_river", "hero_gold"]
const LEGEND_SKINS := ["hero_moon", "hero_eclipse"]
const FANCY := ["festival", "river", "gold", "moon", "eclipse"]
const DRAW_TABLES := ["weapon", "skin", "character"]
const COIN_AMOUNTS := [1000, 5000, 10000, 100000]


static func empty_state() -> Dictionary:
	var bag: Dictionary = {}
	for row in WEAPONS:
		bag[str(row["id"])] = {"level": 0, "low": 0, "mid": 0, "high": 0}
	return bag


static func weapon_ids() -> Array:
	var ids: Array = []
	for row in WEAPONS:
		ids.append(str(row["id"]))
	return ids


static func coming_later(id: String) -> bool:
	return id == "dark_sword" or id == "dark_wand" or id == "dark_bow"


static func drawable_ids() -> Array:
	var ids: Array = []
	for raw in weapon_ids():
		var id := str(raw)
		if not coming_later(id):
			ids.append(id)
	return ids


static func _clear_later(bag: Dictionary) -> Dictionary:
	for raw in weapon_ids():
		var id := str(raw)
		if coming_later(id):
			bag[id] = {"level": 0, "low": 0, "mid": 0, "high": 0}
	return bag


static func weapon_row(id: String) -> Dictionary:
	for row in WEAPONS:
		if str(row["id"]) == id:
			return row
	return {}


static func weapon_name(id: String) -> String:
	var row := weapon_row(id)
	if row.is_empty():
		return id
	return str(row["name"])


static func family_of(id: String) -> String:
	var row := weapon_row(id)
	return str(row.get("family", ""))


static func element_of_weapon(id: String) -> String:
	var row := weapon_row(id)
	return str(row.get("element", ""))


static func skills_of(id: String) -> Array:
	var row := weapon_row(id)
	var listed: Variant = row.get("skills", [])
	if listed is Array:
		return listed
	return []


static func skill_name(id: String) -> String:
	if SKILLS.has(id):
		return str(SKILLS[id]["name"])
	return id


static func element_of(id: String) -> String:
	if SKILLS.has(id):
		return str(SKILLS[id]["element"])
	return ""


static func power_of(id: String) -> float:
	if SKILLS.has(id):
		return float(SKILLS[id]["power"])
	return 0.0


static func needs_aim(id: String) -> bool:
	if SKILLS.has(id):
		return bool(SKILLS[id]["aim"])
	return false


static func tint(element: String) -> Color:
	match element:
		"fire":
			return Color("e07a3d")
		"ice":
			return Color("7eb6e0")
		"lightning":
			return Color("e6c36a")
		"dark":
			return Color("6a4a86")
		_:
			return Color("c44536")


static func level_factor(level: int) -> float:
	var step := clampi(level, 1, 10) - 1
	return 1.0 + 0.1 * float(step)


static func step_cost(level: int) -> int:
	return 10 * (1 << clampi(level, 0, 9))


static func step_bank(level: int) -> String:
	if level <= 2:
		return "low"
	if level <= 5:
		return "mid"
	return "high"


static func can_raise(level: int) -> bool:
	if level < 0 or level >= 10:
		return false
	if level + 1 >= 9 and level < 8:
		return false
	return true


static func bank_label(bank: String) -> String:
	match bank:
		"low":
			return "Low"
		"mid":
			return "Mid"
		"high":
			return "Level 8"
		_:
			return bank


static func fancy_dresses() -> Array:
	var out: Array = []
	for dress in FANCY:
		out.append(dress)
	return out


static func is_fancy(dress: String) -> bool:
	return dress in FANCY


static func is_dress_key(id: String) -> bool:
	return dress_of_key(id) != ""


static func dress_of_key(id: String) -> String:
	if not id.begins_with("hero_"):
		return ""
	var dress := id.substr(5)
	if dress in FANCY:
		return dress
	return ""


static func skin_label(key: String) -> String:
	match key:
		"hero":
			return "New skin"
		"hero_school":
			return "School uniform"
		"hero_nc":
			return "Night coat"
		"hero_festival":
			return "Festival"
		"hero_river":
			return "River"
		"hero_blossom":
			return "Blossom"
		"hero_gold":
			return "Gold trim"
		"hero_moon":
			return "Moon"
		"hero_eclipse":
			return "Eclipse"
		_:
			return key


static func dress_band(dress: String) -> String:
	if dress == "moon" or dress == "eclipse":
		return "Legend"
	if is_fancy(dress):
		return "Beauty"
	return "Normal"


static func road_gift(level: int) -> Dictionary:
	if level < 5 or level > 70 or level % 5 != 0:
		return {}
	var index := int(level / 5) - 1
	var element := "fire" if index % 2 == 0 else "lightning"
	var families: Array = ["sword", "wand", "bow"]
	var family := str(families[index % 3])
	return {"id": element + "_" + family, "bank": "low", "count": 3}


static func roll(table: String, pity_a: int, pity_s: int) -> Dictionary:
	var band := "b"
	if pity_s >= 49:
		band = "s"
	elif pity_a >= 19:
		band = "s" if randf() < 0.01 else "a"
	else:
		var shot := randf()
		if shot < 0.01:
			band = "s"
		elif shot < 0.11:
			band = "a"
		else:
			band = "b"
	var next_a := pity_a + 1
	var next_s := pity_s + 1
	if band == "s":
		next_a = 0
		next_s = 0
	elif band == "a":
		next_a = 0
	return {"band": band, "a": next_a, "s": next_s, "prize": _prize(table, band)}


static func pack_weapons(bag: Dictionary) -> String:
	var parts: PackedStringArray = PackedStringArray()
	for id in weapon_ids():
		var row: Dictionary = bag.get(id, {})
		var level := int(row.get("level", 0))
		var low := int(row.get("low", 0))
		var mid := int(row.get("mid", 0))
		var high := int(row.get("high", 0))
		if level == 0 and low == 0 and mid == 0 and high == 0:
			continue
		parts.append("%s:%d:%d:%d:%d" % [id, level, low, mid, high])
	return "|".join(parts)


static func unpack_weapons(text: String) -> Dictionary:
	var bag := empty_state()
	if text == "":
		return bag
	for piece in text.split("|", false):
		var bits: PackedStringArray = str(piece).split(":", false)
		if bits.size() < 5:
			continue
		var id := str(bits[0])
		if not bag.has(id):
			continue
		bag[id] = {
			"level": clampi(int(bits[1]), 0, 10),
			"low": maxi(0, int(bits[2])),
			"mid": maxi(0, int(bits[3])),
			"high": maxi(0, int(bits[4])),
		}
	return _clear_later(bag)


static func merge_weapons(local: Dictionary, text: String) -> Dictionary:
	var bag := unpack_weapons("")
	var cloud := unpack_weapons(text)
	for id in weapon_ids():
		var here: Dictionary = local.get(id, {})
		var there: Dictionary = cloud.get(id, {})
		bag[id] = {
			"level": maxi(int(here.get("level", 0)), int(there.get("level", 0))),
			"low": maxi(int(here.get("low", 0)), int(there.get("low", 0))),
			"mid": maxi(int(here.get("mid", 0)), int(there.get("mid", 0))),
			"high": maxi(int(here.get("high", 0)), int(there.get("high", 0))),
		}
	return _clear_later(bag)


static func pack_worn(slots: Array) -> String:
	var parts: PackedStringArray = PackedStringArray()
	var i := 0
	while i < 2:
		var slot: Dictionary = {}
		if i < slots.size() and slots[i] is Dictionary:
			slot = slots[i]
		var id := str(slot.get("id", ""))
		var skill := str(slot.get("skill", ""))
		if id == "" or skill == "":
			parts.append("")
		else:
			parts.append(id + ":" + skill)
		i += 1
	return "|".join(parts)


static func unpack_worn(text: String, bag: Dictionary) -> Array:
	var slots: Array = [{}, {}]
	var parts: PackedStringArray = text.split("|", true)
	var i := 0
	while i < 2 and i < parts.size():
		var piece := str(parts[i])
		var cut := piece.find(":")
		if cut > 0:
			var id := piece.substr(0, cut)
			var skill := piece.substr(cut + 1)
			var row: Dictionary = bag.get(id, {})
			if int(row.get("level", 0)) >= 1 and skill in skills_of(id):
				slots[i] = {"id": id, "skill": skill}
		i += 1
	if str(slots[0].get("id", "")) != "" and str(slots[0].get("id", "")) == str(slots[1].get("id", "")):
		slots[1] = {}
	if str(slots[0].get("skill", "")) != "" and str(slots[0].get("skill", "")) == str(slots[1].get("skill", "")):
		slots[1] = {}
	return slots


static func merge_worn(local: Array, text: String, bag: Dictionary) -> Array:
	var cloud := unpack_worn(text, bag)
	var checked := unpack_worn(pack_worn(local), bag)
	var out: Array = [{}, {}]
	var i := 0
	while i < 2:
		if not checked[i].is_empty():
			out[i] = checked[i]
		elif not cloud[i].is_empty():
			out[i] = cloud[i]
		i += 1
	if str(out[0].get("id", "")) != "" and str(out[0].get("id", "")) == str(out[1].get("id", "")):
		out[1] = {}
	return out


static func pack_pity(pity_a: Dictionary, pity_s: Dictionary) -> String:
	var parts: PackedStringArray = PackedStringArray()
	for table in DRAW_TABLES:
		parts.append("%d,%d" % [int(pity_a.get(table, 0)), int(pity_s.get(table, 0))])
	return "|".join(parts)


static func unpack_pity(text: String) -> Dictionary:
	var pity_a: Dictionary = {"weapon": 0, "skin": 0, "character": 0}
	var pity_s: Dictionary = {"weapon": 0, "skin": 0, "character": 0}
	var parts: PackedStringArray = text.split("|", false)
	var i := 0
	while i < DRAW_TABLES.size() and i < parts.size():
		var bits: PackedStringArray = str(parts[i]).split(",", false)
		var table := str(DRAW_TABLES[i])
		if bits.size() >= 2:
			pity_a[table] = clampi(int(bits[0]), 0, 49)
			pity_s[table] = clampi(int(bits[1]), 0, 49)
		i += 1
	return {"a": pity_a, "s": pity_s}


static func merge_pity(local_a: Dictionary, local_s: Dictionary, text: String) -> Dictionary:
	var cloud: Dictionary = unpack_pity(text)
	var cloud_a: Dictionary = cloud["a"]
	var cloud_s: Dictionary = cloud["s"]
	var pity_a: Dictionary = {}
	var pity_s: Dictionary = {}
	for table in DRAW_TABLES:
		pity_a[table] = maxi(int(local_a.get(table, 0)), int(cloud_a.get(table, 0)))
		pity_s[table] = maxi(int(local_s.get(table, 0)), int(cloud_s.get(table, 0)))
	return {"a": pity_a, "s": pity_s}


static func pack_roads(paid: Dictionary) -> String:
	var parts: PackedStringArray = PackedStringArray()
	var levels: Array = paid.keys()
	levels.sort()
	for level in levels:
		var n := int(level)
		if n > 0:
			parts.append(str(n))
	return ",".join(parts)


static func unpack_roads(text: String) -> Dictionary:
	var paid: Dictionary = {}
	if text == "":
		return paid
	for piece in text.split(",", false):
		var n := int(piece)
		if n > 0:
			paid[n] = true
	return paid


static func merge_roads(local: Dictionary, text: String) -> Dictionary:
	var paid := unpack_roads(text)
	for key in local.keys():
		paid[int(key)] = true
	return paid


static func _prize(table: String, band: String) -> Dictionary:
	if table == "skin":
		return _skin_prize(band)
	if table == "character":
		return _character_prize(band)
	return _weapon_prize(band)


static func _weapon_prize(band: String) -> Dictionary:
	if band == "s":
		return _shards("high", 4, 6)
	if band == "a":
		var roll := randi() % 3
		if roll == 0:
			return _shards("mid", 3, 5)
		if roll == 1:
			return _coins()
		return _skin("normal")
	if randi() % 2 == 0:
		return _coins()
	return _shards("low", 2, 3)


static func _skin_prize(band: String) -> Dictionary:
	if band == "s":
		return _skin("legend")
	if band == "a":
		var roll := randi() % 3
		if roll == 0:
			return _skin("beauty")
		if roll == 1:
			return _coins()
		return {"kind": "absorber", "count": randi_range(2, 3)}
	var low := randi() % 3
	if low == 0:
		return _coins()
	if low == 1:
		return _shards("low", 2, 3)
	return _skin("normal")


static func _character_prize(band: String) -> Dictionary:
	if band == "s":
		return {"kind": "legend", "count": randi_range(2, 3)}
	if band == "a":
		var roll := randi() % 3
		if roll == 0:
			return {"kind": "absorber", "count": randi_range(2, 4)}
		if roll == 1:
			return _coins()
		return _skin("normal")
	var low := randi() % 3
	if low == 0:
		return _coins()
	if low == 1:
		return _shards("low", 2, 3)
	return _skin("normal")


static func _coins() -> Dictionary:
	return {"kind": "coins", "amount": int(COIN_AMOUNTS[randi() % COIN_AMOUNTS.size()])}


static func _shards(bank: String, low: int, high: int) -> Dictionary:
	var ids := drawable_ids()
	return {
		"kind": "shards",
		"id": str(ids[randi() % ids.size()]),
		"bank": bank,
		"count": randi_range(low, high),
	}


static func prize_lines(table: String, band: String) -> PackedStringArray:
	var lines := PackedStringArray()
	if table == "skin":
		if band == "s":
			lines.append("A legend skin: Moon or Eclipse.")
		elif band == "a":
			lines.append("A beauty skin: Festival, River, or Gold trim.")
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("2 to 3 absorber collections.")
		else:
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("2 to 3 Low collections of a weapon that is already out.")
			lines.append("A normal skin: New skin, School uniform, or Night coat.")
	elif table == "character":
		if band == "s":
			lines.append("2 to 3 legend collections. The legend soldier is not in the clan yet.")
		elif band == "a":
			lines.append("2 to 4 absorber collections.")
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("A normal skin: New skin, School uniform, or Night coat.")
		else:
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("2 to 3 Low collections of a weapon that is already out.")
			lines.append("A normal skin: New skin, School uniform, or Night coat.")
	else:
		if band == "s":
			lines.append("4 to 6 Level 8 collections of a weapon that is already out.")
		elif band == "a":
			lines.append("3 to 5 Mid collections of a weapon that is already out.")
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("A normal skin: New skin, School uniform, or Night coat.")
		else:
			lines.append("1000, 5000, 10000, or 100000 coins.")
			lines.append("2 to 3 Low collections of a weapon that is already out.")
	return lines


static func _skin(pool: String) -> Dictionary:
	var keys: Array = NORMAL_SKINS
	if pool == "beauty":
		keys = BEAUTY_SKINS
	elif pool == "legend":
		keys = LEGEND_SKINS
	return {"kind": "skin", "key": str(keys[randi() % keys.size()])}
