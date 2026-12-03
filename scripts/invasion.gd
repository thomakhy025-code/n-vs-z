extends RefCounted

# One saved attack: five waves, a diamond order, and a wave-5 skill order.
# The plan is stored in its own progress keys. A signed-in Save also uploads
# invasions/{uid} as one plan string. Search reads another account's plan.

const PLAN_CAP := 927

const Catalog = preload("res://scripts/unit_catalog.gd")
const Story = preload("res://scripts/story.gd")

const BUDGETS: Array[int] = [60, 80, 100, 100, 100]
const WAVE_AT: Array[float] = [10.0, 25.0, 40.0, 55.0, 70.0]
const GEM_STEP := 3000
const SKILL_STEP := 2000
const SKILL_IDS: Array[String] = ["stop", "up", "guard", "rally", "dispel"]
const CALL_COST := {
	"sword": 5,
	"archer": 10,
	"lancer": 8,
	"shield": 8,
	"horse": 10,
	"assassin": 10,
	"saber": 15,
	"suicide": 8,
	"heal": 12,
	"level": 12,
	"berserker": 40,
	"walker": 4,
	"runner": 5,
	"herald": 10,
	"viper": 8,
	"shell": 12,
	"howler": 10,
	"reaver": 12,
	"storm": 16,
	"oni": 25,
	"knives": 5,
	"firebow": 16,
	"javelin": 8,
	"ward": 12,
	"fan": 10,
	"drum": 12,
	"cow": 8,
	"bomber": 8,
	"moth": 10,
	"brood": 12,
	"elder": 10,
	"glut": 10,
	"buck": 8,
	"smog": 6,
	"aria": 10,
	"scope": 12,
	"absorber": 12,
}


static func wave_at(index: int) -> float:
	return WAVE_AT[clampi(index, 0, WAVE_AT.size() - 1)]


static func gem_step() -> int:
	return GEM_STEP


static func skill_step() -> int:
	return SKILL_STEP


static func budget_at(index: int) -> int:
	return BUDGETS[clampi(index, 0, BUDGETS.size() - 1)]


static func skill_name(id: String) -> String:
	match id:
		"stop":
			return "Value stopping"
		"up":
			return "Damage up"
		"guard":
			return "Guard"
		"rally":
			return "Rally"
		"dispel":
			return "Dispel"
		_:
			return id


static func lane_name(index: int) -> String:
	match index:
		0:
			return "Top"
		1:
			return "Middle"
		_:
			return "Bottom"


static func empty_plan() -> Dictionary:
	var waves: Array = []
	var wave_i := 0
	while wave_i < 5:
		waves.append([[], [], []])
		wave_i += 1
	return {"waves": waves, "gems": [], "skills": []}


static func roster(cleared: int, met: Array) -> Array:
	var ids: Array = []
	var seen: Dictionary = {}
	for raw in Story.known_ids(cleared):
		_push_id(ids, seen, str(raw))
	for raw in met:
		var ident := str(raw)
		if ident == "boss" or ident == "ling":
			continue
		_push_id(ids, seen, ident)
	_push_id(ids, seen, "absorber")
	return ids


static func cost_of(id: String) -> int:
	if CALL_COST.has(id):
		return int(CALL_COST[id])
	var row := _row(id)
	if row.is_empty():
		return 0
	return int(row["cost"])


static func short_of(id: String) -> String:
	var row := _row(id)
	if row.is_empty():
		return id
	return str(row.get("short", id))


static func entry_of(id: String) -> Dictionary:
	var row := _row(id)
	if row.is_empty():
		return {}
	return row.duplicate()


static func wave_cost(wave: Variant) -> int:
	if not (wave is Array):
		return 0
	var lanes: Array = wave
	var total := 0
	for lane_v in lanes:
		if not (lane_v is Array):
			continue
		var lane: Array = lane_v
		for raw in lane:
			total += cost_of(str(raw))
	return total


static func count_wave(wave: Variant, id: String) -> int:
	var total := 0
	if id == "" or not (wave is Array):
		return 0
	var lanes: Array = wave
	for lane_v in lanes:
		if not (lane_v is Array):
			continue
		var lane: Array = lane_v
		for raw in lane:
			if str(raw) == id:
				total += 1
	return total


static func can_place(wave: Variant, index: int, id: String) -> bool:
	var cost := cost_of(id)
	if cost <= 0 or index < 0 or index >= BUDGETS.size():
		return false
	return wave_cost(wave) + cost <= BUDGETS[index]


static func within_budget(plan: Dictionary) -> bool:
	var waves_v: Variant = plan.get("waves", [])
	if not (waves_v is Array):
		return false
	var waves: Array = waves_v
	if waves.size() != 5:
		return false
	var wave_i := 0
	while wave_i < 5:
		if wave_cost(waves[wave_i]) > BUDGETS[wave_i]:
			return false
		wave_i += 1
	return true


static func plan_ids(plan: Dictionary) -> Array:
	var ids: Array = []
	var seen: Dictionary = {}
	var waves_v: Variant = plan.get("waves", [])
	if waves_v is Array:
		var waves: Array = waves_v
		for wave_v in waves:
			if not (wave_v is Array):
				continue
			var wave: Array = wave_v
			for lane_v in wave:
				if not (lane_v is Array):
					continue
				var lane: Array = lane_v
				for raw in lane:
					_push_id(ids, seen, str(raw))
	return ids


static func last_wave_counts(waves_v: Variant) -> Dictionary:
	var bag: Dictionary = {}
	if not (waves_v is Array):
		return bag
	var waves: Array = waves_v
	if waves.size() < 5 or not (waves[4] is Array):
		return bag
	var wave: Array = waves[4]
	for lane_v in wave:
		if not (lane_v is Array):
			continue
		var lane: Array = lane_v
		for raw in lane:
			var ident := str(raw)
			bag[ident] = int(bag.get(ident, 0)) + 1
	return bag


static func fit_gems(raw: Variant, waves_v: Variant) -> Array:
	var counts := last_wave_counts(waves_v)
	var used: Dictionary = {}
	var out: Array = []
	if not (raw is Array):
		return out
	var gems: Array = raw
	for item in gems:
		var ident := str(item)
		if cost_of(ident) <= 0:
			continue
		var have := int(used.get(ident, 0))
		var room := int(counts.get(ident, 0))
		if have >= room:
			continue
		used[ident] = have + 1
		out.append(ident)
		if out.size() >= 10:
			break
	return out


static func pack_plan(plan: Dictionary) -> Dictionary:
	var gems: Array = fit_gems(plan.get("gems", []), plan.get("waves", []))
	return {
		"waves": pack_waves(plan.get("waves", [])),
		"gems": _pack_gems(gems),
		"skills": _pack_skills(plan.get("skills", [])),
	}


static func pack_text(plan: Dictionary) -> String:
	var packed := pack_plan(plan)
	return str(packed.get("waves", "")) + "~" + str(packed.get("gems", "")) + "~" + str(packed.get("skills", ""))


static func share_text(waves_text: String, gems_text: String, skills_text: String) -> String:
	if not _waves_fit(waves_text):
		return ""
	var plan := read_plan(waves_text, gems_text, skills_text, known_ids())
	if plan_ids(plan).is_empty() or not within_budget(plan):
		return ""
	var text := pack_text(plan)
	if text.length() == 0 or text.length() > PLAN_CAP or not _plan_chars(text):
		return ""
	return text


static func unpack_text(text: String) -> Dictionary:
	if text.length() == 0 or text.length() > PLAN_CAP or not _plan_chars(text):
		return empty_plan()
	var bits: PackedStringArray = text.split("~", true)
	if bits.size() != 3:
		return empty_plan()
	var waves_text := str(bits[0])
	var gems_text := str(bits[1])
	var skills_text := str(bits[2])
	if not _waves_fit(waves_text):
		return empty_plan()
	var plan := read_plan(waves_text, gems_text, skills_text, known_ids())
	if plan_ids(plan).is_empty() or not within_budget(plan):
		return empty_plan()
	return plan


static func known_ids() -> Array:
	var ids: Array = []
	var seen: Dictionary = {}
	_collect_ids(ids, seen, Catalog.player_roster())
	_collect_ids(ids, seen, Catalog.enemy_roster())
	return ids


static func pack_waves(raw: Variant) -> String:
	var waves: Array = []
	if raw is Array:
		waves = raw
	var parts: PackedStringArray = PackedStringArray()
	var wave_i := 0
	while wave_i < 5:
		var lanes: Array = [[], [], []]
		if wave_i < waves.size() and waves[wave_i] is Array:
			lanes = waves[wave_i]
		var lane_bits: PackedStringArray = PackedStringArray()
		var lane_i := 0
		while lane_i < 3:
			var ids: PackedStringArray = PackedStringArray()
			if lane_i < lanes.size() and lanes[lane_i] is Array:
				var lane: Array = lanes[lane_i]
				for item in lane:
					var ident := str(item)
					if cost_of(ident) > 0:
						ids.append(ident)
			lane_bits.append(",".join(ids))
			lane_i += 1
		parts.append(";".join(lane_bits))
		wave_i += 1
	return "|".join(parts)


static func read_plan(waves_text: String, gems_text: String, skills_text: String, allowed: Array) -> Dictionary:
	var allow: Dictionary = {}
	for raw in allowed:
		allow[str(raw)] = true
	var plan := empty_plan()
	plan["gems"] = _read_gems(gems_text, allow)
	plan["skills"] = _read_skills(skills_text)
	if waves_text == "":
		plan["gems"] = fit_gems(plan["gems"], plan["waves"])
		return plan
	var wave_bits: PackedStringArray = waves_text.split("|", true)
	var waves: Array = plan["waves"]
	var wave_i := 0
	while wave_i < 5 and wave_i < wave_bits.size():
		var built: Array = _read_wave(str(wave_bits[wave_i]), allow, BUDGETS[wave_i])
		waves[wave_i] = built
		wave_i += 1
	plan["waves"] = waves
	plan["gems"] = fit_gems(plan["gems"], waves)
	return plan


static func fallback_plan() -> Dictionary:
	return {
		"waves": [
			_wave("sword,sword,sword,sword", "archer,archer", "sword,sword,sword,sword"),
			_wave("shield,shield", "lancer,lancer", "sword,sword,sword,sword"),
			_wave("saber,sword,sword", "horse,lancer,sword", "archer,archer"),
			_wave("berserker", "saber,lancer", "sword"),
			_wave("horse,horse", "heal,level", "archer,archer"),
		],
		"gems": ["horse", "horse", "heal", "level", "archer", "archer"],
		"skills": ["up", "guard", "rally", "stop", "dispel"],
	}


static func probe_plan() -> Dictionary:
	var plan := empty_plan()
	var waves: Array = plan["waves"]
	var counts: Array[int] = [12, 16, 20, 20, 20]
	var wave_i := 0
	while wave_i < 5:
		var wave: Array = waves[wave_i]
		var lane: Array = wave[0]
		var n := 0
		while n < counts[wave_i]:
			lane.append("sword")
			n += 1
		wave_i += 1
	plan["gems"] = ["sword"]
	plan["skills"] = ["stop", "up", "up"]
	return plan


static func _read_wave(text: String, allow: Dictionary, room: int) -> Array:
	var lanes: Array = [[], [], []]
	var lane_bits: PackedStringArray = text.split(";", true)
	var spent := 0
	var lane_i := 0
	while lane_i < 3:
		var kept: Array = []
		if lane_i < lane_bits.size():
			var id_bits: PackedStringArray = str(lane_bits[lane_i]).split(",", false)
			for part in id_bits:
				var ident := str(part).strip_edges()
				if ident == "" or not allow.has(ident):
					continue
				var cost := cost_of(ident)
				if cost <= 0 or spent + cost > room:
					continue
				if ident == "absorber" and (count_wave(lanes, "absorber") > 0 or kept.has("absorber")):
					continue
				kept.append(ident)
				spent += cost
		lanes[lane_i] = kept
		lane_i += 1
	return lanes


static func _read_gems(text: String, allow: Dictionary) -> Array:
	var out: Array = []
	if text == "":
		return out
	for part in text.split(",", false):
		var ident := str(part).strip_edges()
		if ident == "" or not allow.has(ident) or cost_of(ident) <= 0:
			continue
		out.append(ident)
		if out.size() >= 10:
			break
	return out


static func _read_skills(text: String) -> Array:
	var out: Array = []
	if text == "":
		return out
	for part in text.split(",", false):
		var ident := str(part).strip_edges()
		if not SKILL_IDS.has(ident):
			continue
		out.append(ident)
		if out.size() >= 10:
			break
	return out


static func _pack_gems(raw: Variant) -> String:
	var ids: PackedStringArray = PackedStringArray()
	if raw is Array:
		var gems: Array = raw
		for item in gems:
			var ident := str(item)
			if cost_of(ident) <= 0:
				continue
			ids.append(ident)
			if ids.size() >= 10:
				break
	return ",".join(ids)


static func _pack_skills(raw: Variant) -> String:
	var ids: PackedStringArray = PackedStringArray()
	if raw is Array:
		var skills: Array = raw
		for item in skills:
			var ident := str(item)
			if not SKILL_IDS.has(ident):
				continue
			ids.append(ident)
			if ids.size() >= 10:
				break
	return ",".join(ids)


static func _wave(top: String, mid: String, bot: String) -> Array:
	return [_lane(top), _lane(mid), _lane(bot)]


static func _lane(text: String) -> Array:
	var out: Array = []
	if text == "":
		return out
	for part in text.split(",", false):
		var ident := str(part).strip_edges()
		if ident != "":
			out.append(ident)
	return out


static func _row(id: String) -> Dictionary:
	if id == "":
		return {}
	var row: Dictionary = Catalog.find_in(Catalog.player_roster(), id)
	if row.is_empty():
		row = Catalog.find_in(Catalog.enemy_roster(), id)
	return row


static func _collect_ids(ids: Array, seen: Dictionary, roster: Array) -> void:
	for row in roster:
		if row is Dictionary:
			var entry: Dictionary = row
			_push_id(ids, seen, str(entry.get("id", "")))


static func _waves_fit(waves_text: String) -> bool:
	if waves_text == "":
		return true
	var parts: PackedStringArray = waves_text.split("|", true)
	if parts.size() != 5:
		return false
	var wave_i := 0
	while wave_i < 5:
		var spent := 0
		var lane_bits: PackedStringArray = str(parts[wave_i]).split(";", true)
		if lane_bits.size() != 3:
			return false
		var lane_i := 0
		while lane_i < 3:
			var lane_text := str(lane_bits[lane_i])
			if lane_text != "":
				var id_bits: PackedStringArray = lane_text.split(",", false)
				for part in id_bits:
					var ident := str(part).strip_edges()
					var cost := cost_of(ident)
					if cost <= 0:
						return false
					spent += cost
			lane_i += 1
		if spent > BUDGETS[wave_i]:
			return false
		wave_i += 1
	return true


static func _plan_chars(text: String) -> bool:
	var i := 0
	while i < text.length():
		var code := text.unicode_at(i)
		var digit := code >= 48 and code <= 57
		var upper := code >= 65 and code <= 90
		var lower := code >= 97 and code <= 122
		var mark := code == 44 or code == 59 or code == 124 or code == 126
		if not digit and not upper and not lower and not mark:
			return false
		i += 1
	return true


static func _push_id(ids: Array, seen: Dictionary, id: String) -> void:
	if id == "" or seen.has(id) or cost_of(id) <= 0:
		return
	seen[id] = true
	ids.append(id)
