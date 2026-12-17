extends Control

const UiSkin = preload("res://scripts/ui_skin.gd")
const Catalog = preload("res://scripts/unit_catalog.gd")
const Painter = preload("res://scripts/painter.gd")
const BattleScript = preload("res://scripts/battle.gd")
const SceneryScript = preload("res://scripts/scenery.gd")
const Levels = preload("res://scripts/levels.gd")
const Story = preload("res://scripts/story.gd")
const MangaScript = preload("res://scripts/manga.gd")
const DuelGift = preload("res://scripts/duel_gift.gd")
const Early = preload("res://scripts/early_roster.gd")
const DemoScript = preload("res://scripts/unlock_demo.gd")
const SkillReward = preload("res://scripts/skill_reward.gd")
const DragScroll = preload("res://scripts/drag_scroll.gd")
const Invasion = preload("res://scripts/invasion.gd")
const InvasionDesk = preload("res://scripts/invasion_desk.gd")
const FightGateScript = preload("res://scripts/fight_gate.gd")
const START_ART: Texture2D = preload("res://art/start_gate.png")
const HOME_ART: Texture2D = preload("res://art/home_gate.png")

const SAVE_PATH := "user://progress.cfg"
const GUEST_PATH := "user://guest.cfg"
const ARMORY_PATH := "user://armory.cfg"

const HOW_TO := "This is a side-view gate battle. Your clan gate is on the left. The cursed gate is on the right. Both have 2000 blood.

Fighters and the hero are born on the ground behind their own gate, so a new call is not standing in the fight. The other side cannot walk past a gate into the ground behind it. Someone standing there can still hit a fighter in front of that gate when the attack reaches. A blow that would have hit someone behind the gate hits the gate instead. A fighter who stays behind their castle for 10 seconds is set down in front of it.

You start with one call, the sword ninja. A lesson ends when their gate breaks and nine of that monster come out, three on each road. Kill all nine and that soldier is yours. Until you know six, bring who you have. After that, choose 6. Value builds by itself. Hold the phone or iPad sideways. Press the field and the stick appears under that hand, then follows the drag. The call buttons sit along the bottom, and the two worn weapons sit at the bottom right.

There are three roads. Soldiers only march forward on the road where you called them, and they fight only that road. The Berserker stands across all three roads, hits every road at once, and enemies on every road can hit the Berserker. The assassin blinks past every other fighter and crosses roads to kill an archer, a leveling caster, or a healing caster. She cuts no one else. The first time a house falls to half blood, a wind helps that side: fighters of the other team who have crossed the middle are blown back to the center and lose half of the blood they still have. You move the hero onto any road with the stick under your hand, or with WASD. J uses the first worn weapon and K uses the second. A sword swings and a bow shoots. Number keys call the soldiers you brought, in order, onto the hero's road.

If a runner slips past the line, you are the one who runs back. If your gate breaks, you lose. On a lesson, breaking their gate is not the end: nine of that monster walk out, and you win when those nine are dead. On level 40, a general walks out after their gate falls, and you win when the general dies. Every other level ends when their gate breaks.

When their gate is down to a quarter of its blood, they immediately gain their starting gold again. At half blood, on every level, they gain 100 value at once. From level 20 on they also gain 100 value when the gate is still at 70% blood.

The other gate calls its own fighters. On levels 1 to 19 the fight starts with walkers, and each other monster of that band joins on a later level, one at a time. From level 20 they are walkers, runners, a howler, a viper, a storm, a herald, a shell, and an oni. From level 41 those monsters are faster and harder, and Moth, Elder, Glut, and Brood join them. The howler hangs behind its castle. Only an archer can hit it there. It swings from behind the castle onto a fighter with a long reach, including an archer, a leveling caster, or a healing caster, then stays on the road. That swing deals double against a long reach. The viper's bite holds one fighter still for 2 seconds. For a short time they cannot move or attack, and they hold the hurt pose until it ends. A healing caster can clear it. If two fighters are in front, it bites the one who hits harder and does not hold them. Most blows miss the viper. The storm waits 4 seconds, then lightning hits the fighter in front and jumps to four others, one by one, and holds each for 1 second. After five of those strikes, the next one hits every enemy on every road and the lightning links them all. The herald deals no damage. When an enemy enters its long reach, it calls two walkers where it stands, every 2 seconds. The shell is slow, hits softly, and carries a great deal of blood. Moth flies on one road. A short weapon cannot hit it, and those fighters stop beneath it, though they still fight a closer fighter on the ground. Elder appears somewhere on the road, strikes whoever is nearest, friend or foe, and fades after 15 seconds. Many blows miss Elder. Glut is very slow. It eats the fighter in front, except a berserker or a flyer, then sits for 5 seconds and heals. Brood bites, and when it dies three quick Lings crawl out. On soldier levels they wear modern kit, and they hit harder than before. Knives match the sword soldier. The firebow is thin-blooded and hits hard, then leaves fire on that spot for 3 seconds. The fan is thin-blooded, barely hurts, and once every 10 seconds it blows its road. The gust hits only the other side, pushing those fighters in front of it back by a quarter of the road. A berserker ignores that gust and covers the fighters behind him. That gust also stretches any fire or ice and keeps it burning 2 seconds longer. On that road it blows away smoke laid by the other side, and the road stays clear until the fan blows again. Smoke laid by a teammate spreads across the whole road. Each road holds at most two. The ward carries a great shield, a great deal of blood, and hits for 5. The javelin throws five lances in an arc, each a heavy hit, then fights up close with a sword. The drum lifts three allies at once, the way a leveling caster lifts one. On levels 21 to 40 a cow waits 4 seconds, then the first charge hits harder than the blows after it, and it fights up close, slower and softer than a rider. From level 41 a crow does the same and hits harder: it waits 3 seconds, strikes the first enemy hard, then fights like the horse rider. From level 61, Smog, Buck, Scope, and Aria join them. Smog deals no damage and lays smoke where it walks. The smoke hides that stretch for 15 seconds. A teammate's fan on that road spreads the smoke across the whole road. An enemy fan's gust blows it away. Buck fires a shotgun once a second, four times, then reloads for 2 seconds. Scope fires a long heavy shot every 3 seconds and has little blood. Aria sings, and the lift is half of a leveling caster, on every ally on every road at once. The bomber is fragile, its hit is heavy, and it strikes the berserker when one is alive. Level 40's general is an officer.

Play lists seventy levels. The first is open. Winning a level opens the next. Levels 1 to 20 are monsters, and that is where each soldier is learned. Levels 21 to 40 are human soldiers. Levels 41 to 60 are monsters again, and the new monsters begin. Levels 61 to 70 alternate, monster then soldier, starting with monsters. The new soldiers begin on the soldier turns. Your purse stays the same. Theirs gets heavier as the levels climb, and it eases a little when the soldiers first arrive. Before you choose who to bring, the level shows the other side, each fighter with a skin and a name. Press a name to read blood, damage, attacking distance, attacking range, speed, and the special skill.

Each level you open pays 100 diamonds. Clearing a level also pays coins. The base is 200 coins times the level. Three minutes or less doubles that, five minutes or less adds half, six minutes or less pays the base, and a longer clear pays half. On a level you have not cleared, the fight also pays 0.25% of that base each second it is still going. Those coins stay if your gate falls. A level you have already cleared does not pay this. On a cleared level, Automatic finish skips the fight and pays the coins from your last clear. You can take that 50 times. While any are missing, 5 return every half hour. Until a clear is remembered, the stake is the base. Coins are not diamonds. Home has Upgrade. The hero and each soldier you have learned can be ranked 20 times. Each rank adds 5% of that character's blood and damage. Reach, cost, and speed stay the same. Upgrade can also raise your castle blood by 200 a time, and your value by 0.1 each second a time. Twenty is the last. Every 10 levels you choose a skill, skills rank up like fighters, and each use costs 45 value. A cast locks every skill for 10 seconds.

Home is the night gate: Shop, Characters, Upgrade, the levels, and How to play are there, and the diamond count hangs by the lantern. During a fight, Home at the top returns you there.

The shop sells one new skin for the hero and one for each soldier. A skin costs 200 diamonds. Buying it does not put it on. Wear it from Characters, and Nothing puts the old clothes back.

On the website, progress follows your Google account. Sign in and the levels you have opened, your diamonds, your coins, your ranks, and your skins stay with that account, so a phone, a tablet, and a computer can share them. The first sign-in asks for a name. Ranking lists signed-in players: a higher level cleared ranks above a lower one, and the same level ranks the shorter clear time first. A profile shows that name, the best tag, the hero, and a favourite character.

1 vs 1 is on the home screen. It is locked, and it will appear in the future. It is two clans. Each side chooses 6 of the 11. Both have the same value, the same calls, the same roads, the same wind, and a hero. Before the search, choose Your ranks or Maximum. Your ranks uses the ranks saved on each account. Maximum locks both sides at rank 20. The host's choice is what the match uses, and the other ninja can leave. On this page, press Find opponent. The game looks for one other ninja and connects. The match runs until a gate falls. A 1 vs 1 pays no coins. You do not type an address or a code. On a computer build, Host opens port 3001 and the other ninja joins the address.

Escape or Back returns to the title."

var loadout: Array = []
var roster: Array = []
var card_panels: Dictionary = {}
var detail_label: Label
var count_label: Label
var start_button: Button
var last_id: String = ""
var unlocked: int = 1
var cleared: int = 0
var duel_celebrated: bool = false
var duel_celebrate: bool = false
var story_version: int = Story.VERSION
var story_seen: Dictionary = {}
var saved_lang: String = "en"
var early_fresh: bool = false
var intros: Dictionary = {}
var story_layer: CanvasLayer = null
var diamonds: int = 0
var coins: int = 0
var level_pay: Dictionary = {}
var auto_left: int = 50
var auto_at: float = 0.0
var auto_line: String = ""
var hold_fraction: float = 0.0
var held_now: int = 0
var hold_dirty: bool = false
var hold_wait: float = 0.0
var upgrades: Dictionary = {}
var upgrade_reset_hold: int = 0
var upgrade_from_result: bool = false
var skill_marks: Dictionary = {}
var skill_due: int = 0
var skill_follow: Callable = Callable()
var last_clear_time: float = 0.0
var last_clear_coins: int = 0
var last_clear_band: String = ""
var saber_skin: bool = false
var saber_worn: String = "none"
var navy_settled: bool = false
var _navy_dirty: bool = false
var _navy_checked: bool = false
var _navy_was_settled: bool = false
var _navy_local_paid: bool = false
var _navy_grant_amount: int = 0
var sheet_owned: Dictionary = {}
var sheet_worn: Dictionary = {}
var weapons: Dictionary = {}
var worn_slots: Array = [{}, {}]
var absorber_level: int = 0
var absorber_bank: int = 0
var legend_bank: int = 0
var pity_a: Dictionary = {"weapon": 0, "skin": 0, "character": 0}
var pity_s: Dictionary = {"weapon": 0, "skin": 0, "character": 0}
var road_paid: Dictionary = {}
var last_pull: String = ""
var draw_kind: String = "weapon"
var draw_error: String = ""
var draw_sheet: String = ""
var reveal_queue: Array = []
var weapon_focus: int = 0
var diamond_paid: int = 1
var code_paid: bool = false
var tester: bool = false
var code_lock: bool = false
var code_note: Label = null
var name_note: Label = null
var rank_cleared: int = 0
var rank_time: float = 0.0
var game_name: String = ""
var favorite: String = ""
var favorite_skin: String = ""
var favourites: Array = []
var best_rank: int = 0
var rank_rows: Array = []
var viewing: Dictionary = {}
var rank_wait: bool = false
var profile_from_rank: bool = false
var profile_own: bool = false
var was_cloud_signed: bool = false
var applied_uid: String = ""
var switch_open: bool = false
var switch_from_uid: String = ""
var held_profile: Dictionary = {}
const ROAD_DIAMONDS := 100
const AUTO_STOCK := 50
const AUTO_RETURN := 5
const AUTO_WAIT := 1800.0
const SKIN_COST := 200
const RESET_DIAMONDS := 500
const RESET_LABEL := "Reset upgrades · 500 diamonds"
const VIP_CODE := "tomissogood0205"
const VIP_DIAMONDS := 100000000
const TESTER_CODE := "tomissogood0205"
const TESTER_TOKEN := "tester:1"
const WEB_CODE_OPEN := """
(function(){
  document.body.style.touchAction = 'manipulation';
  var old = document.getElementById('nvsz-code');
  if (old) { old.focus(); return; }
  var canvas = document.querySelector('canvas');
  var rect = canvas ? canvas.getBoundingClientRect() : {left:0, top:0, width:window.innerWidth, height:window.innerHeight};
  var input = document.createElement('input');
  input.id = 'nvsz-code';
  input.type = 'text';
  input.maxLength = 32;
  input.autocomplete = 'off';
  input.autocapitalize = 'none';
  input.autocorrect = 'off';
  input.spellcheck = false;
  input.enterKeyHint = 'done';
  input.placeholder = 'Code';
  input.setAttribute('aria-label', 'Code');
  var css = input.style;
  css.position = 'fixed';
  css.zIndex = '40';
  css.boxSizing = 'border-box';
  css.left = (rect.left + rect.width * 0.12) + 'px';
  css.top = (rect.top + Math.max(88, Math.min(rect.height * 0.2, 150))) + 'px';
  css.width = (rect.width * 0.76) + 'px';
  css.height = '52px';
  css.fontSize = '16px';
  css.textAlign = 'center';
  css.color = '#1c140e';
  css.background = '#fff8ea';
  css.border = '3px solid #e6c36a';
  css.borderRadius = '12px';
  css.outline = 'none';
  css.padding = '8px 12px';
  css.touchAction = 'manipulation';
  window.__nvCode = '';
  window.__nvCodeDone = 0;
  input.addEventListener('input', function(){
    var clean = input.value.replace(/[^0-9A-Za-z]/g, '').slice(0, 32);
    if (clean !== input.value) input.value = clean;
    window.__nvCode = clean;
  });
  input.addEventListener('keydown', function(ev){
    if (ev.key === 'Enter') {
      window.__nvCode = input.value.replace(/[^0-9A-Za-z]/g, '');
      window.__nvCodeDone = 1;
      input.blur();
    }
  });
  document.body.appendChild(input);
  input.focus();
})();
"""
const WEB_CODE_CLOSE := """
(function(){
  var old = document.getElementById('nvsz-code');
  if (old) old.remove();
  document.body.style.touchAction = 'none';
  window.__nvCode = '';
  window.__nvCodeDone = 0;
})();
"""
const WEB_NAME_OPEN := """
(function(){
  document.body.style.touchAction = 'manipulation';
  function keep(raw) {
    var out = '';
    var text = String(raw || '');
    for (var i = 0; i < text.length; i++) {
      var c = text.charAt(i);
      var ok = (c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
      if (ok && out.length < 16) out += c;
    }
    return out;
  }
  var old = document.getElementById('nvsz-name');
  if (old) { old.focus(); return; }
  var canvas = document.querySelector('canvas');
  var rect = canvas ? canvas.getBoundingClientRect() : {left:0, top:0, width:window.innerWidth, height:window.innerHeight};
  var input = document.createElement('input');
  input.id = 'nvsz-name';
  input.type = 'text';
  input.maxLength = 16;
  input.autocomplete = 'off';
  input.autocapitalize = 'none';
  input.autocorrect = 'off';
  input.spellcheck = false;
  input.enterKeyHint = 'done';
  input.placeholder = 'Name';
  input.setAttribute('aria-label', 'Name');
  var css = input.style;
  css.position = 'fixed';
  css.zIndex = '40';
  css.boxSizing = 'border-box';
  css.left = (rect.left + rect.width * 0.12) + 'px';
  css.top = (rect.top + Math.max(88, Math.min(rect.height * 0.2, 150))) + 'px';
  css.width = (rect.width * 0.76) + 'px';
  css.height = '52px';
  css.fontSize = '16px';
  css.textAlign = 'center';
  css.color = '#1c140e';
  css.background = '#fff8ea';
  css.border = '3px solid #e6c36a';
  css.borderRadius = '12px';
  css.outline = 'none';
  css.padding = '8px 12px';
  css.touchAction = 'manipulation';
  window.__nvName = '';
  window.__nvNameDone = 0;
  input.addEventListener('input', function(){
    var clean = keep(input.value);
    if (clean !== input.value) input.value = clean;
    window.__nvName = clean;
  });
  input.addEventListener('keydown', function(ev){
    if (ev.key === 'Enter') {
      window.__nvName = keep(input.value);
      window.__nvNameDone = 1;
      input.blur();
    }
  });
  document.body.appendChild(input);
  input.focus();
})();
"""
const WEB_NAME_CLOSE := """
(function(){
  var old = document.getElementById('nvsz-name');
  if (old) old.remove();
  document.body.style.touchAction = 'none';
  window.__nvName = '';
  window.__nvNameDone = 0;
})();
"""
const WEB_FULLSCREEN := """
(function () {
  var active = document.fullscreenElement || document.webkitFullscreenElement;
  if (active) {
    if (document.exitFullscreen) document.exitFullscreen();
    else if (document.webkitExitFullscreen) document.webkitExitFullscreen();
    return;
  }
  var canvas = document.getElementById('canvas');
  if (canvas && canvas.requestFullscreen) canvas.requestFullscreen();
  else if (canvas && canvas.webkitRequestFullscreen) canvas.webkitRequestFullscreen();
  else if (document.documentElement && document.documentElement.requestFullscreen) document.documentElement.requestFullscreen();
  else if (document.documentElement && document.documentElement.webkitRequestFullscreen) document.documentElement.webkitRequestFullscreen();
})();
"""
var chosen_level: int = 1
var foe_return: bool = false
var screen: String = "menu"
var layout_account: bool = false
var picking_duel: bool = false
var duel_choice: String = "own"
var duel_mode: String = "own"
var terms_known: bool = false
var duel_sent: bool = false
var duel_started: bool = false
var left_ids: Array = []
var right_ids: Array = []
var left_skin: Dictionary = {}
var right_skin: Dictionary = {}
var left_rank_pack: String = ""
var right_rank_pack: String = ""
var duel_left: Array = []
var duel_right: Array = []
var duel_skins: Dictionary = {}
var duel_status: Label
var duel_code: TextEdit
var duel_address: LineEdit
var invasion_waves: String = ""
var invasion_gems: String = ""
var invasion_skills: String = ""
var invasion_plan: Dictionary = {}
var invasion_found: bool = false
var invasion_squad: Array = []
var invasion_remote: bool = false
var invasion_drill: bool = false
var invasion_note: String = ""
var invasion_owner: String = ""
var invasion_attacker: String = ""
var invasion_score: int = 1000
var invasion_played: bool = false
var invasion_wait: bool = false
var invasion_left: float = 0.0
var character_id: String = ""
var character_skin: int = 0
var character_cheer: bool = false


func _ready() -> void:
	Tr.install()
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	Engine.time_scale = 1.0
	roster = Catalog.player_roster()
	_bind_inputs()
	_load_progress()
	_bind_net()
	_bind_cloud()
	if _has_arg("--layout"):
		_layout_check()
	elif _has_arg("--unlock-check"):
		_unlock_check()
	elif _has_arg("--win-check"):
		_win_check()
	elif _has_arg("--shot"):
		_shot_flow()
	elif _has_arg("--promo"):
		_promo_reel()
	elif _has_arg("--sim-cheap"):
		_start_battle(["sword", "archer", "shield", "lancer", "horse", "heal"], "sim")
	elif _has_arg("--sim"):
		_start_battle(["sword", "archer", "shield", "lancer", "berserker", "heal"], "sim")
	elif _has_arg("--duel-smoke"):
		_duel_probe()
	elif _has_arg("--smoke"):
		_prove_characters()
		_start_battle(["sword", "archer", "shield", "lancer", "berserker", "heal"], "smoke")
	else:
		_show_start()


func _has_arg(flag: String) -> bool:
	return flag in OS.get_cmdline_user_args() or flag in OS.get_cmdline_args()


func _harness() -> bool:
	return _has_arg("--smoke") or _has_arg("--layout") or _has_arg("--sim") or _has_arg("--sim-cheap") or _has_arg("--shot") or _has_arg("--win-check") or _has_arg("--unlock-check") or _has_arg("--duel-smoke") or _has_arg("--roster-probe") or _has_arg("--look-shot") or _has_arg("--promo")


func _maybe_demo() -> bool:
	if picking_duel or _harness():
		return false
	if chosen_level < 1 or chosen_level > Levels.count():
		return false
	var kind := _next_intro()
	if kind == "":
		return false
	_play_demo(kind)
	return true


func _play_demo(kind: String) -> void:
	screen = "demo"
	_clear_screens()
	var demo = DemoScript.new()
	demo.kind = kind
	demo.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(demo)
	demo.finished.connect(_on_demo_done.bind(kind), CONNECT_ONE_SHOT)


func _on_demo_done(kind: String) -> void:
	_mark_intro(kind)
	Sfx.hush()
	_save_progress()
	_show_foes()


func _next_intro() -> String:
	for item in _intro_roster(chosen_level):
		var id := str(item)
		if not _intro_seen(id):
			return id
	return ""


func _intro_roster(level_index: int) -> Array:
	var rules: Dictionary = Levels.level(level_index)
	var ids: Array = []
	var bag: Dictionary = {}
	_intro_add(ids, bag, BattleScript.enemy_ids(level_index, rules, 0.0))
	if bag.has("brood"):
		_intro_add(ids, bag, ["ling"])
	if bool(rules.get("boss", false)):
		_intro_add(ids, bag, ["boss"])
	return ids


func _intro_add(ids: Array, bag: Dictionary, raw: Array) -> void:
	for item in raw:
		var id := str(item)
		if id == "" or bag.has(id) or not _catalog_foe(id):
			continue
		bag[id] = true
		ids.append(id)


func _catalog_foe(id: String) -> bool:
	return not Catalog.find_in(Catalog.enemy_roster(), id).is_empty()


func _early_id(id: String) -> bool:
	return Early.order().has(id)


func _intro_seen(id: String) -> bool:
	if _early_id(id):
		return bool(Early.demos.get(id, false))
	return bool(intros.get(id, false))


func _mark_intro(id: String) -> void:
	if id == "":
		return
	if _early_id(id):
		Early.mark_demo(id)
		return
	if _catalog_foe(id):
		intros[id] = true


func _pack_intros() -> String:
	var names: Array = []
	for key in intros.keys():
		var id := str(key)
		if not bool(intros.get(id, false)) or _early_id(id) or not _catalog_foe(id):
			continue
		names.append(id)
	names.sort()
	var parts := PackedStringArray()
	for item in names:
		parts.append(str(item))
	return ",".join(parts)


func _unpack_intros(text: String) -> Dictionary:
	var bag: Dictionary = {}
	if text == "":
		return bag
	for part in text.split(",", false):
		var id := str(part).strip_edges()
		if id == "" or _early_id(id) or not _catalog_foe(id):
			continue
		bag[id] = true
	return bag


func _promo_reel() -> void:
	Tr.set_lang("en")
	loadout = ["sword", "archer", "shield", "saber", "horse", "berserker"]
	chosen_level = 3
	screen = "battle"
	_clear_screens()
	_drop_battle()
	var battle = BattleScript.new()
	add_child(battle)
	battle.rank_mode = "own"
	battle.rank_left = {}
	battle.rank_right = {}
	_arm_battle(battle)
	battle.start(loadout, "promo", 3)


func _shot_flow() -> void:
	_show_menu()
	for _i in 3:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var image := get_viewport().get_texture().get_image()
	var path := ProjectSettings.globalize_path("res://menu_shot.png")
	print("SAVED ", path, " err=", image.save_png(path))
	_start_battle(["sword", "archer", "shield", "saber", "berserker", "heal"], "shot")


func _bind_inputs() -> void:
	_bind("move_left", [KEY_A, KEY_LEFT])
	_bind("move_right", [KEY_D, KEY_RIGHT])
	_bind("move_up", [KEY_W, KEY_UP])
	_bind("move_down", [KEY_S, KEY_DOWN])
	_bind("sword", [KEY_J])
	_bind("shoot", [KEY_K])
	_bind("pause", [KEY_ESCAPE])
	_bind("slot1", [KEY_1])
	_bind("slot2", [KEY_2])
	_bind("slot3", [KEY_3])
	_bind("slot4", [KEY_4])
	_bind("slot5", [KEY_5])
	_bind("slot6", [KEY_6])


func _bind(action: String, keys: Array) -> void:
	if not InputMap.has_action(action):
		InputMap.add_action(action)
	else:
		InputMap.action_erase_events(action)
	for keycode in keys:
		var event := InputEventKey.new()
		event.physical_keycode = keycode
		InputMap.action_add_event(action, event)


func _clear_screens() -> void:
	_drop_story()
	_close_web_code()
	_close_web_name()
	var doomed: Array = []
	for child in get_children():
		if child is Control:
			doomed.append(child)
	for child in doomed:
		child.visible = false
		child.queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("pause"):
		return
	if screen == "how" or screen == "levels" or screen == "shop" or screen == "skin" or screen == "characters" or screen == "character" or screen == "code":
		_show_menu()
		get_viewport().set_input_as_handled()
	elif screen == "duel":
		show_title()
		get_viewport().set_input_as_handled()
	elif screen == "foe_detail":
		_show_foes()
		get_viewport().set_input_as_handled()
	elif screen == "foe" or screen == "demo":
		if screen == "demo":
			Sfx.hush()
		_show_levels()
		get_viewport().set_input_as_handled()
	elif screen == "select":
		_leave_select()
		get_viewport().set_input_as_handled()
	elif screen == "invasion" or screen == "invasion_attack" or screen == "invasion_defend":
		if screen == "invasion":
			_show_menu()
		else:
			_show_invasion()
		get_viewport().set_input_as_handled()


func _account_pending() -> bool:
	if not Cloud.signed_in or Cloud.uid() == "":
		return false
	if Cloud.last_error != "" and not switch_open and applied_uid == "":
		return false
	return applied_uid != Cloud.uid() or not Cloud.profile_ready


func _start_note() -> String:
	if _account_pending():
		if Cloud.last_error != "":
			return Cloud.last_error
		return "Opening your account."
	if Cloud.signed_in:
		var who := game_name
		if who == "":
			who = Cloud.display_name
		if who == "":
			who = Cloud.email
		if who == "":
			who = "Google"
		return Tr.t("Progress follows this Google account · ") + who
	return "Sign in with Google. Progress follows that account."


func _show_start() -> void:
	screen = "start"
	_clear_screens()
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	var back := TextureRect.new()
	back.set_anchors_preset(Control.PRESET_FULL_RECT)
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	back.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	back.texture = START_ART
	root.add_child(back)
	var plate := PanelContainer.new()
	plate.set_anchors_preset(Control.PRESET_CENTER_TOP)
	plate.offset_left = -250.0
	plate.offset_right = 250.0
	plate.offset_top = 42.0
	plate.offset_bottom = 420.0
	plate.mouse_filter = Control.MOUSE_FILTER_STOP
	plate.add_theme_stylebox_override("panel", UiSkin.wood_frame())
	root.add_child(plate)
	var sheet := PanelContainer.new()
	sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sheet.add_theme_stylebox_override("panel", UiSkin.parchment())
	plate.add_child(sheet)
	var margin := MarginContainer.new()
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 26)
	margin.add_theme_constant_override("margin_bottom", 26)
	sheet.add_child(margin)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 14)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_child(box)
	var title := UiSkin.label("N-vs-Z", 48, Color("6b3a1e"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(title)
	var note := UiSkin.label(_start_note(), 18, Color("6b3a1e"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.custom_minimum_size = Vector2(440, 0)
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(note)
	var ready := _menu_button("Ready", Color("c44536"), _enter_from_start, 440, 26)
	ready.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	if _account_pending():
		ready.disabled = true
		_solid_disabled(ready, Color("8a5a4a"), Color("f3e6c8"))
	box.add_child(ready)
	if _wants_account_row():
		var switch_b := _menu_button("Switch account", Color("fff8ea"), _switch_account, 440, 18)
		switch_b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(switch_b)
		if Cloud.signed_in:
			var guest := _menu_button("Play as guest", Color("f3e6c8"), _play_guest, 440, 18)
			guest.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
			box.add_child(guest)


func _enter_from_start() -> void:
	if _account_pending():
		return
	load_fight(Callable(self, "_show_menu"), [{"ids": ["sword"], "pack": {}, "session": true}], "ready")


func _show_menu() -> void:
	if OS.has_feature("web") and Cloud.signed_in and not Cloud.profile_ready:
		_show_opening()
		return
	if _needs_name():
		_show_name()
		return
	screen = "menu"
	_clear_screens()
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	var back := TextureRect.new()
	back.set_anchors_preset(Control.PRESET_FULL_RECT)
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	back.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	back.texture = HOME_ART
	root.add_child(back)
	var shell := PanelContainer.new()
	shell.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	shell.offset_left = -560.0
	shell.offset_top = 12.0
	shell.offset_right = -16.0
	shell.offset_bottom = 708.0
	shell.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shell.add_theme_stylebox_override("panel", UiSkin.wood_frame())
	root.add_child(shell)
	var sheet := PanelContainer.new()
	sheet.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sheet.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sheet.add_theme_stylebox_override("panel", UiSkin.parchment())
	shell.add_child(sheet)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 3)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sheet.add_child(box)
	var title := UiSkin.label("Home", 32, Color("6b3a1e"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.add_child(title)
	box.add_child(_lang_row())
	var night := UiSkin.label("The clan gate, after dark.", 15, Color("8a5a2a"))
	night.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	night.mouse_filter = Control.MOUSE_FILTER_IGNORE
	night.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.add_child(night)
	var purse := UiSkin.label("◆  %d" % diamonds, 30, Color("1c140e"))
	purse.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	purse.mouse_filter = Control.MOUSE_FILTER_IGNORE
	purse.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.add_child(purse)
	var diamonds_name := UiSkin.label("diamonds", 13, Color("8a5a2a"))
	diamonds_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	diamonds_name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	diamonds_name.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.add_child(diamonds_name)
	var coin_purse := UiSkin.label("Coins  %d" % coins, 15, Color("8a5a2a"))
	coin_purse.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	coin_purse.mouse_filter = Control.MOUSE_FILTER_IGNORE
	coin_purse.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	box.add_child(coin_purse)
	if _wants_account_row():
		var account := UiSkin.label(_account_line(), 14, Color("6b3a1e"))
		account.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		account.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		account.mouse_filter = Control.MOUSE_FILTER_IGNORE
		account.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		account.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		box.add_child(account)
		box.add_child(_home_button("Switch account", Color("fff8ea"), _switch_account))
		if Cloud.signed_in and game_name.length() >= 2:
			box.add_child(_home_button("Profile", Color("f3e6c8"), _show_own_profile))
	var nxt := _next_index()
	if nxt >= 1:
		var road: Dictionary = Levels.level(nxt)
		box.add_child(_home_button("Next level · %s" % str(road["name"]), Color("c44536"), next_level))
	else:
		box.add_child(_home_button("Play", Color("c44536"), _show_levels))
	box.add_child(_fight_group())
	box.add_child(_home_button("Choose a level", Color("e6c36a"), _show_levels))
	box.add_child(_home_button("Shop", Color("7ec8b3"), _show_shop))
	box.add_child(_grouped_pair(
		"Weapon", Color("e07a3d"), _show_weapon,
		"Lucky draw", Color("7a4a9a"), _show_draw
	))
	box.add_child(_grouped_pair(
		"Upgrade", Color("e6c36a"), _show_upgrade,
		"Characters", Color("1e3f8f"), _show_characters
	))
	if _wants_account_row():
		box.add_child(_home_button("Ranking", Color("e7c07a"), _show_rank))
	box.add_child(_fullscreen_button())
	var gear := GearButton.new()
	gear.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	gear.offset_left = -62.0
	gear.offset_top = 8.0
	gear.offset_right = -12.0
	gear.offset_bottom = 58.0
	gear.z_index = 50
	root.add_child(gear)
	var settings := _settings_card()
	settings.visible = false
	settings.z_index = 49
	settings.set_meta("home_settings", true)
	root.add_child(settings)
	gear.pressed.connect(func() -> void:
		settings.visible = not settings.visible
		Sfx.play("click", 1.0, -6.0)
	)
	_begin_duel_gift(root)


func _lang_row() -> HBoxContainer:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 8)
	row.add_child(_lang_button("English", "en"))
	row.add_child(_lang_button("繁體中文", "zh"))
	row.add_child(_lang_button("簡體中文", "zh_cn"))
	return row


func _lang_button(label: String, code: String) -> Button:
	var on := Tr.lang == code
	var button := _menu_button(label, Color("e8c27a") if on else Color("f6e6c4"), func() -> void: _choose_lang(code), 0, 14)
	button.custom_minimum_size = Vector2(0, 34)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	button.clip_text = true
	return button


func _choose_lang(code: String) -> void:
	var next := "en"
	if code == "zh" or code == "zh_cn":
		next = code
	if Tr.lang == next:
		return
	Tr.set_lang(next)
	saved_lang = next
	_apply_lang_font()
	_save_progress()
	_show_menu()


func _apply_lang_font() -> void:
	Tr.install()
	remove_theme_font_override("font")


func _home_button(text: String, color: Color, action: Callable) -> Button:
	var button := _menu_button(text, color, action, 0, 16)
	button.custom_minimum_size = Vector2(0, 40)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return button


func _grouped_pair(left_text: String, left_color: Color, left_call: Callable, right_text: String, right_color: Color, right_call: Callable) -> PanelContainer:
	var tray := PanelContainer.new()
	tray.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tray.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tray.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	tray.add_theme_stylebox_override("panel", UiSkin.tray())
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 8)
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(_home_button(left_text, left_color, left_call))
	row.add_child(_home_button(right_text, right_color, right_call))
	tray.add_child(row)
	return tray


func _fight_group() -> PanelContainer:
	var tray := PanelContainer.new()
	tray.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tray.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tray.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	tray.add_theme_stylebox_override("panel", UiSkin.tray())
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8)
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_child(_home_button("Invasion", Color("8d3a4a"), _show_invasion))
	var duel := _duel_button()
	duel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	duel.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	column.add_child(duel)
	tray.add_child(column)
	return tray


func _fullscreen_button() -> Button:
	var full := Button.new()
	full.text = Tr.t("Full screen")
	full.set_meta("en", "Full screen")
	full.disabled = false
	full.mouse_filter = Control.MOUSE_FILTER_STOP
	full.custom_minimum_size = Vector2(0, 40)
	full.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	full.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	UiSkin.apply(full, Color("f3e6c8"), 16, Color("1c140e"))
	full.pressed.connect(_toggle_fullscreen)
	return full


func _settings_card() -> PanelContainer:
	var shell := PanelContainer.new()
	shell.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	shell.offset_left = -468.0
	shell.offset_top = 64.0
	shell.offset_right = -12.0
	shell.offset_bottom = 248.0
	shell.mouse_filter = Control.MOUSE_FILTER_STOP
	shell.add_theme_stylebox_override("panel", UiSkin.wood_frame())
	var sheet := PanelContainer.new()
	sheet.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sheet.size_flags_vertical = Control.SIZE_EXPAND_FILL
	sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sheet.add_theme_stylebox_override("panel", UiSkin.parchment())
	shell.add_child(sheet)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 6)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sheet.add_child(box)
	if _wants_account_row():
		var account_text := "Sign out" if Cloud.signed_in else "Switch account"
		var account_color := Color("8d6a45") if Cloud.signed_in else Color("fff8ea")
		box.add_child(_grouped_pair(
			account_text, account_color, _on_account_button,
			"Quit", Color("6b3a32"), func() -> void: get_tree().quit()
		))
	else:
		box.add_child(_home_button("Quit", Color("6b3a32"), func() -> void: get_tree().quit()))
	box.add_child(_grouped_pair(
		"Code", Color("c4a574"), _show_code,
		"How to play", Color("f3e6c8"), _show_how
	))
	return shell


func _open_home_settings() -> void:
	var panel := _control_meta(self, "home_settings")
	if panel != null:
		panel.visible = true


func _vscroll() -> ScrollContainer:
	var scroll := DragScroll.new()
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	return scroll


func _show_how() -> void:
	screen = "how"
	var box := _open_page("How to play")
	var scroll := _vscroll()
	box.add_child(scroll)
	var body := UiSkin.label(HOW_TO, 16, Color("2c2118"))
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	scroll.add_child(body)
	scroll.resized.connect(_fit_scroll_label.bind(scroll, body))
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _skin_ids() -> Array:
	return ["hero", "sword", "archer", "shield", "saber", "lancer", "berserker", "horse", "suicide", "assassin", "heal", "level"]


func _school_key(id: String) -> String:
	if id == "hero":
		return "hero_school"
	return id + "_u"


func _night_key(id: String) -> String:
	if id == "hero":
		return "hero_nc"
	return Painter.night_code(id)


func _known_skin(id: String) -> bool:
	if Armory.is_dress_key(id):
		return true
	if id in _skin_ids() or id == "hero_school" or id == "hero_nc" or Painter.night_kind(id) != "":
		return true
	if id.ends_with("_u") and id.length() > 2:
		var base := id.substr(0, id.length() - 2)
		return base in _skin_ids() and base != "hero"
	return false


func _skin_title(id: String) -> String:
	match id:
		"sword":
			return "Sword"
		"archer":
			return "Archer"
		"shield":
			return "Shield"
		"saber":
			return "Saber"
		"lancer":
			return "Lancer"
		"berserker":
			return "Berserker"
		"horse":
			return "Horse"
		"suicide":
			return "Bomb"
		"assassin":
			return "Assassin"
		"heal":
			return "Heal"
		"level":
			return "Level"
		"hero":
			return "Hero"
		_:
			return id


func _skin_line(id: String) -> String:
	match id:
		"sword":
			return "Black hood, silver bands, and a silver sword."
		"archer":
			return "Green scarf, green eyes, bow, and a quiver."
		"shield":
			return "Brown coat and a round gold shield."
		"saber":
			return "Black hood, red scarf, and a dark curved sword."
		"lancer":
			return "Blue hood and a blue spear."
		"berserker":
			return "Red armor, bare arms, and a gold axe."
		"horse":
			return "Black rider, red saddle, and a gold sword."
		"suicide":
			return "Black hood, red sash, and a lit bomb."
		"assassin":
			return "Purple hood and a purple dagger."
		"heal":
			return "White robe and a teal crystal staff."
		"level":
			return "Gold hood and an open scroll."
		"hero":
			return "White hood, red scarf, and a silver sword."
		_:
			return ""


func _page_list(box: VBoxContainer) -> VBoxContainer:
	var scroll := _vscroll()
	box.add_child(scroll)
	var list := VBoxContainer.new()
	list.add_theme_constant_override("separation", 16)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)
	return list


func _show_code() -> void:
	screen = "code"
	var box := _open_page("Code")
	var hint := UiSkin.label("Enter letters and numbers.", 16, Color("6b3a32"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(hint)
	var note := UiSkin.label("", 18, Color("1c140e"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if _web_touch():
		hint.text = Tr.t("Tap the white box, type letters and numbers, then press Redeem.")
		var gap := Control.new()
		gap.custom_minimum_size = Vector2(0, 64)
		gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(gap)
		box.add_child(note)
		code_note = note
		var redeem_touch := _menu_button("Redeem", Color("f6c445"), func() -> void: _apply_typed_code(_web_code_text(), note), 220, 18)
		redeem_touch.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(redeem_touch)
		var again := _menu_button("Type", Color("e6c36a"), _open_web_code, 220, 18)
		again.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(again)
		var back_touch := _menu_button("Back", Color("c4a574"), _show_menu)
		back_touch.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(back_touch)
		_open_web_code()
		return
	var field := LineEdit.new()
	field.placeholder_text = Tr.t("Code")
	field.max_length = 32
	field.alignment = HORIZONTAL_ALIGNMENT_CENTER
	field.custom_minimum_size = Vector2(0, 52)
	field.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	field.add_theme_font_size_override("font_size", 22)
	field.add_theme_color_override("font_color", Color("1c140e"))
	field.add_theme_color_override("font_placeholder_color", Color("8a6a4a"))
	field.add_theme_stylebox_override("normal", UiSkin.panel(Color("fff8ea"), Color("e6c36a"), 12, 3))
	field.add_theme_stylebox_override("focus", UiSkin.panel(Color("fff8ea"), Color("c44536"), 12, 3))
	field.text_changed.connect(_keep_code_text.bind(field))
	box.add_child(field)
	box.add_child(note)
	var redeem := _menu_button("Redeem", Color("f6c445"), func() -> void: _redeem_code(field, note), 220, 18)
	redeem.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(redeem)
	field.text_submitted.connect(func(_text: String) -> void: _redeem_code(field, note))
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)
	field.grab_focus()


func _process(_delta: float) -> void:
	if invasion_wait:
		invasion_left -= _delta
		if invasion_left <= 0.0:
			_use_builtin_invasion()
			if screen == "invasion_defend":
				_show_invasion_defend()
	if not OS.has_feature("web"):
		return
	if screen == "code" and code_note != null:
		var flag: Variant = JavaScriptBridge.eval("window.__nvCodeDone||0", true)
		if int(flag) == 1:
			JavaScriptBridge.eval("window.__nvCodeDone=0", true)
			_apply_typed_code(_web_code_text(), code_note)
	if screen == "name" and name_note != null:
		var named: Variant = JavaScriptBridge.eval("window.__nvNameDone||0", true)
		if int(named) == 1:
			JavaScriptBridge.eval("window.__nvNameDone=0", true)
			_commit_name(_web_name_text(), name_note)


func _web_touch() -> bool:
	if not OS.has_feature("web"):
		return false
	var touch: Variant = JavaScriptBridge.eval("((navigator.maxTouchPoints||0)>0||('ontouchstart' in window))?1:0", true)
	return int(touch) == 1


func _web_phrase(script: String, word: String) -> String:
	var shown := Tr.t(word).replace("'", "").replace("\\", "")
	return script.replace("'" + word + "'", "'" + shown + "'")


func _open_web_code() -> void:
	if not OS.has_feature("web"):
		return
	JavaScriptBridge.eval(_web_phrase(WEB_CODE_OPEN, "Code"), true)


func _close_web_code() -> void:
	code_note = null
	if not OS.has_feature("web"):
		return
	JavaScriptBridge.eval(WEB_CODE_CLOSE, true)


func _open_web_name() -> void:
	if not OS.has_feature("web"):
		return
	JavaScriptBridge.eval(_web_phrase(WEB_NAME_OPEN, "Name"), true)


func _close_web_name() -> void:
	name_note = null
	if not OS.has_feature("web"):
		return
	JavaScriptBridge.eval(WEB_NAME_CLOSE, true)


func _web_name_text() -> String:
	if not OS.has_feature("web"):
		return ""
	var raw: Variant = JavaScriptBridge.eval("(document.getElementById('nvsz-name')&&document.getElementById('nvsz-name').value)||window.__nvName||''", true)
	return str(raw)


func _web_code_text() -> String:
	if not OS.has_feature("web"):
		return ""
	var raw: Variant = JavaScriptBridge.eval("(document.getElementById('nvsz-code')&&document.getElementById('nvsz-code').value)||window.__nvCode||''", true)
	return str(raw)


func _keep_code_text(text: String, field: LineEdit) -> void:
	if code_lock:
		return
	var clean := ""
	for i in text.length():
		var ch := text.substr(i, 1)
		var code := ch.unicode_at(0)
		var letter := (code >= 65 and code <= 90) or (code >= 97 and code <= 122)
		var digit := code >= 48 and code <= 57
		if letter or digit:
			clean += ch
	if clean == text:
		return
	code_lock = true
	field.text = clean
	field.caret_column = clean.length()
	code_lock = false


func _redeem_code(field: LineEdit, note: Label) -> void:
	if _apply_typed_code(field.text, note):
		field.text = ""


func _apply_typed_code(raw: String, note: Label) -> bool:
	var typed := raw.strip_edges().to_lower()
	if typed == TESTER_CODE:
		return _accept_tester(note)
	return _accept_vip(typed, note)


func _accept_tester(note: Label) -> bool:
	tester = true
	if not duel_celebrated:
		duel_celebrate = true
	var gift_line := ""
	if not code_paid:
		if _accept_vip(VIP_CODE, note):
			gift_line = note.text
	_save_progress()
	note.text = Tr.t("This save is a tester.")
	if gift_line != "":
		note.text += " " + gift_line
	note.add_theme_color_override("font_color", Color("1c140e"))
	if OS.has_feature("web"):
		JavaScriptBridge.eval("var el=document.getElementById('nvsz-code');if(el){el.value='';}window.__nvCode='';", true)
	return true


func _accept_vip(typed: String, note: Label) -> bool:
	if typed != VIP_CODE:
		note.text = Tr.t("That code does not pay.")
		note.add_theme_color_override("font_color", Color("8a2e28"))
		return false
	if code_paid:
		note.text = Tr.t("That code is already used.")
		note.add_theme_color_override("font_color", Color("8a2e28"))
		return false
	code_paid = true
	diamonds += VIP_DIAMONDS
	_save_progress()
	note.text = Tr.t("◆  %d diamonds added." % VIP_DIAMONDS)
	note.add_theme_color_override("font_color", Color("1c140e"))
	if OS.has_feature("web"):
		JavaScriptBridge.eval("var el=document.getElementById('nvsz-code');if(el){el.value='';}window.__nvCode='';", true)
	return true


func _show_shop() -> void:
	screen = "shop"
	var box := _open_page("Shop")
	var purse := UiSkin.label("◆  %d diamonds" % diamonds, 22, Color("1c140e"))
	purse.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	purse.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(purse)
	var pay := UiSkin.label("A new level pays %d diamonds. Each skin is %d. Wear it from the home porch." % [ROAD_DIAMONDS, SKIN_COST], 16, Color("6b3a32"))
	pay.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	pay.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	pay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(pay)
	var list := _page_list(box)
	for id in _skin_ids():
		var skin_id := str(id)
		list.add_child(_shop_sheet(skin_id))
		list.add_child(_shop_school(skin_id))
		list.add_child(_shop_night(skin_id))
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _shop_sheet(id: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	var stage := SkinPreview.new()
	stage.kind = id
	stage.sheet = true
	row.add_child(_preview_well(stage, 168, 140))
	var text := VBoxContainer.new()
	text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text.add_theme_constant_override("separation", 6)
	row.add_child(text)
	var name := UiSkin.label("%s skin" % _skin_title(id), 22, Color("1c140e"))
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(name)
	var blurb := UiSkin.label(_skin_line(id), 15, Color("2c2118"))
	blurb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	blurb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(blurb)
	var owned := bool(sheet_owned.get(id, false))
	var caption := "Owned"
	var color := Color("a9b8c9")
	if not owned:
		caption = "Unlock for %d diamonds" % SKIN_COST
		color = Color("f6c445")
	var buy := _menu_button(caption, color, _buy_sheet.bind(id), 220, 16)
	buy.disabled = owned or diamonds < SKIN_COST
	if buy.disabled:
		_solid_disabled(buy, Color("a9b8c9"), Color("3e4a57"))
	text.add_child(buy)
	return row


func _buy_sheet(id: String) -> void:
	if not _known_skin(id) or bool(sheet_owned.get(id, false)) or diamonds < SKIN_COST:
		return
	diamonds -= SKIN_COST
	sheet_owned[id] = true
	_save_progress()
	_keep_shop_place()


func _shop_school(id: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	var stage := SkinPreview.new()
	stage.kind = id
	stage.sheet = false
	stage.dress = "school"
	row.add_child(_preview_well(stage, 168, 140))
	var text := VBoxContainer.new()
	text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text.add_theme_constant_override("separation", 6)
	row.add_child(text)
	var name := UiSkin.label("School uniform", 22, Color("1c140e"))
	name.text = Tr.t(_skin_title(id)) + " · " + Tr.t("School uniform")
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(name)
	var blurb := UiSkin.label("Navy jacket, red scarf, and this fighter's own weapon.", 15, Color("2c2118"))
	blurb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	blurb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(blurb)
	var owned := bool(sheet_owned.get(_school_key(id), false))
	var caption := "Owned"
	var color := Color("a9b8c9")
	if not owned:
		caption = "Unlock for %d diamonds" % SKIN_COST
		color = Color("f6c445")
	var buy := _menu_button(caption, color, _buy_sheet.bind(_school_key(id)), 220, 16)
	buy.disabled = owned or diamonds < SKIN_COST
	if buy.disabled:
		_solid_disabled(buy, Color("a9b8c9"), Color("3e4a57"))
	text.add_child(buy)
	return row


func _shop_night(id: String) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	var stage := SkinPreview.new()
	stage.kind = id
	stage.sheet = false
	stage.dress = "night"
	row.add_child(_preview_well(stage, 168, 140))
	var text := VBoxContainer.new()
	text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text.add_theme_constant_override("separation", 6)
	row.add_child(text)
	var name := UiSkin.label("Night coat", 22, Color("1c140e"))
	name.text = Tr.t(_skin_title(id)) + " · " + Tr.t("Night coat")
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(name)
	var blurb := UiSkin.label("A long black coat with a crimson lining and a gold clasp.", 15, Color("2c2118"))
	blurb.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	blurb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	text.add_child(blurb)
	var night_key := _night_key(id)
	var owned := night_key != "" and bool(sheet_owned.get(night_key, false))
	var caption := "Owned"
	var color := Color("a9b8c9")
	if not owned:
		caption = "Unlock for %d diamonds" % SKIN_COST
		color = Color("f6c445")
	var buy := _menu_button(caption, color, _buy_sheet.bind(night_key), 220, 16)
	buy.disabled = owned or diamonds < SKIN_COST
	if buy.disabled:
		_solid_disabled(buy, Color("a9b8c9"), Color("3e4a57"))
	text.add_child(buy)
	return row


func _show_skin() -> void:
	_show_characters()


func _prove_characters() -> void:
	var berserk_blood := 0.0
	var berserk_value := 0.0
	var berserk_damage := 0.0
	for group in _character_groups():
		var ids: Array = group["ids"]
		var peaks: Dictionary = _group_peaks(ids)
		for raw in ids:
			var id := str(raw)
			if _character_entry(id).is_empty():
				push_error("CHAR missing " + id)
				return
			var pack: Dictionary = _stat_pack(id)
			if int(pack["hp"]) <= 0:
				push_error("CHAR hp " + id)
				return
			_talent_line(id)
			_super_line(id)
			if _skin_choices(id).is_empty():
				push_error("CHAR skins " + id)
				return
			if id == "berserker":
				berserk_blood = float(pack["hp"]) / float(peaks["hp"])
				berserk_value = float(pack["cost"]) / float(peaks["cost"])
				berserk_damage = float(pack["damage"]) / float(peaks["damage"])
	print("CHAR_OK blood=%.2f value=%.2f damage=%.2f" % [berserk_blood, berserk_value, berserk_damage])


func _character_groups() -> Array:
	return [
		{"name": "Ninja", "ids": ["sword", "archer", "shield", "saber", "lancer", "berserker", "horse", "suicide", "assassin", "heal", "level"]},
		{"name": "Brightness", "ids": ["absorber"]},
		{"name": "Human soldiers", "ids": ["knives", "firebow", "fan", "ward", "javelin", "drum", "crow", "cow", "smog", "buck", "scope", "aria", "bomber"]},
		{"name": "Monsters", "ids": ["walker", "runner", "howler", "viper", "storm", "herald", "shell", "oni", "moth", "elder", "glut", "brood", "ling", "boss"]},
	]


func _show_characters() -> void:
	screen = "characters"
	var box := _open_page("Characters")
	var lead := UiSkin.label("Press a character to read them.", 16, Color("6b3a32"))
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lead.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(lead)
	var list := _page_list(box)
	for group in _character_groups():
		var heading := UiSkin.label(str(group["name"]), 22, Color("1c140e"))
		heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
		list.add_child(heading)
		var grid := GridContainer.new()
		grid.columns = 4
		grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		grid.add_theme_constant_override("h_separation", 10)
		grid.add_theme_constant_override("v_separation", 10)
		list.add_child(grid)
		var ids: Array = group["ids"]
		for raw in ids:
			grid.add_child(_character_card(str(raw)))
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _character_card(id: String) -> Button:
	var card := Button.new()
	card.focus_mode = Control.FOCUS_NONE
	card.custom_minimum_size = Vector2(180, 176)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	card.clip_text = true
	UiSkin.apply(card, Color("fff6e4"), 15, Color("1c140e"))
	var column := VBoxContainer.new()
	column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.set_anchors_preset(Control.PRESET_FULL_RECT)
	column.offset_left = 6.0
	column.offset_top = 4.0
	column.offset_right = -6.0
	column.offset_bottom = -4.0
	card.add_child(column)
	var worn: Dictionary = _skin_choices(id)[_worn_skin_index(id)]
	var stage := CharacterStage.new()
	stage.kind = id
	stage.sheet = bool(worn.get("sheet", false))
	stage.dress = str(worn.get("dress", ""))
	stage.motion = false
	column.add_child(_preview_well(stage, 156, 108))
	var name := UiSkin.label(_character_name(id), 15, Color("1c140e"))
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(name)
	card.pressed.connect(_open_character.bind(id))
	return card


func _open_character(id: String) -> void:
	character_id = id
	character_skin = _worn_skin_index(id)
	character_cheer = false
	_show_character()


func _show_character() -> void:
	if character_id == "":
		_show_characters()
		return
	screen = "character"
	var pack: Dictionary = _stat_pack(character_id)
	if character_id == "absorber" and absorber_level > 1:
		pack["hp"] = int(round(float(pack["hp"]) * Armory.level_factor(absorber_level)))
	var peaks: Dictionary = _group_peaks(_group_of(character_id))
	var choices: Array = _skin_choices(character_id)
	character_skin = clampi(character_skin, 0, choices.size() - 1)
	var choice: Dictionary = choices[character_skin]
	var box := _open_page("", true, false)
	var title_row := HBoxContainer.new()
	title_row.alignment = BoxContainer.ALIGNMENT_CENTER
	title_row.add_theme_constant_override("separation", 12)
	box.add_child(title_row)
	title_row.add_child(_menu_button("<", Color("f3e6c8"), _step_character.bind(-1), 64, 26))
	var name := UiSkin.label(_character_name(character_id), 32, Color("f2c14e"))
	name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	name.add_theme_constant_override("outline_size", 8)
	name.add_theme_color_override("font_outline_color", Color("7a4a16"))
	title_row.add_child(name)
	title_row.add_child(_menu_button(">", Color("f3e6c8"), _step_character.bind(1), 64, 26))
	var skin_name := UiSkin.label(str(choice.get("label", "")), 16, Color("6b3a32"))
	skin_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	skin_name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(skin_name)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 12)
	box.add_child(row)
	if choices.size() > 1:
		row.add_child(_menu_button("<", Color("f3e6c8"), _step_skin.bind(-1), 72, 28))
	var stage := CharacterStage.new()
	stage.kind = character_id
	stage.sheet = bool(choice.get("sheet", false))
	stage.dress = str(choice.get("dress", ""))
	stage.motion = true
	if character_cheer:
		stage.cheer = 2.6
		character_cheer = false
	row.add_child(_preview_well(stage, 280, 168))
	if choices.size() > 1:
		row.add_child(_menu_button(">", Color("f3e6c8"), _step_skin.bind(1), 72, 28))
	var scroll := _vscroll()
	box.add_child(scroll)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 8)
	scroll.add_child(column)
	var level := UiSkin.label("Rank %d" % int(pack["rank"]), 18, Color("1c140e"))
	level.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(level)
	column.add_child(_stat_block("Blood  %d" % int(pack["hp"]), float(pack["hp"]) / float(peaks["hp"]), Color("c44536")))
	column.add_child(_stat_block("Value  %d" % int(pack["cost"]), float(pack["cost"]) / float(peaks["cost"]), Color("e6b325")))
	column.add_child(_stat_block("Damage  %d" % int(pack["damage"]), float(pack["damage"]) / float(peaks["damage"]), Color("e07a3d")))
	column.add_child(_stat_block("Speed  %s" % _num(float(pack["speed"])), float(pack["speed"]) / float(peaks["speed"]), Color("2f6f9f")))
	var cool := UiSkin.label(_cooldown_line(character_id, float(pack["cooldown"])), 16, Color("2c2118"))
	cool.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(cool)
	var talent_title := UiSkin.label("Special talent", 18, Color("1c140e"))
	talent_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(talent_title)
	var talent := UiSkin.label(_talent_line(character_id), 15, Color("2c2118"))
	talent.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	talent.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(talent)
	var super_title := UiSkin.label("Superpower", 18, Color("1c140e"))
	super_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(super_title)
	var super_body := UiSkin.label(_super_line(character_id), 15, Color("2c2118"))
	super_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	super_body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(super_body)
	if character_id == "absorber":
		column.add_child(UiSkin.label("Brightness", 18, Color("1c140e")))
		column.add_child(UiSkin.label(Tr.t("Weapon level") + "  %d" % maxi(0, absorber_level), 16, Color("2c2118")))
		column.add_child(UiSkin.label(Tr.t("Collections") + "  %d" % absorber_bank, 16, Color("2c2118")))
		var bright_line := UiSkin.label("Each level adds 10% blood and 10% to the throw.", 15, Color("2c2118"))
		bright_line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		column.add_child(bright_line)
		if absorber_level < 10:
			var bright_cost := Armory.step_cost(absorber_level)
			var bright_name := "Unlock" if absorber_level < 1 else "Raise"
			column.add_child(UiSkin.label(Tr.t("Need") + "  %d" % bright_cost, 15, Color("6b3a32")))
			var bright_btn := _menu_button(bright_name, Color("f6c445"), _raise_absorber, 420, 18)
			bright_btn.disabled = absorber_bank < bright_cost
			column.add_child(bright_btn)
	if choices.size() > 1:
		var caption := "Wear this"
		var color := Color("f6c445")
		var owned := _skin_owned(character_id, choice)
		var wearing := _is_wearing_choice(character_id, choice)
		if not owned:
			caption = "In the shop"
			color = Color("a9b8c9")
		elif wearing:
			caption = "Wearing this"
			color = Color("2e8b57")
		var wear := _menu_button(caption, color, _wear_shown_skin, 420, 18)
		wear.disabled = wearing or not owned
		if not owned:
			_solid_disabled(wear, Color("a9b8c9"), Color("3e4a57"))
		elif wearing:
			_solid_disabled(wear, Color("2e8b57"), Color("e8f6ee"))
		box.add_child(wear)
	var back := _menu_button("Back", Color("e6c36a"), _show_characters)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _step_skin(step: int) -> void:
	var choices: Array = _skin_choices(character_id)
	if choices.size() <= 1:
		return
	var count := choices.size()
	character_skin = (character_skin + step + count) % count
	character_cheer = false
	_show_character()


func _character_order() -> Array:
	var order: Array = []
	for group in _character_groups():
		var ids: Array = group["ids"]
		for raw in ids:
			order.append(str(raw))
	return order


func _step_character(step: int) -> void:
	var order: Array = _character_order()
	var count := order.size()
	if count == 0:
		return
	var at := order.find(character_id)
	if at < 0:
		at = 0
	var next := str(order[(at + step + count) % count])
	character_id = next
	character_skin = _worn_skin_index(next)
	character_cheer = false
	_show_character()


func _wear_shown_skin() -> void:
	var choices: Array = _skin_choices(character_id)
	if character_skin < 0 or character_skin >= choices.size():
		return
	var choice: Dictionary = choices[character_skin]
	if not _skin_owned(character_id, choice) or _is_wearing_choice(character_id, choice):
		return
	if not _commit_wear(character_id, bool(choice.get("sheet", false)), str(choice.get("dress", ""))):
		return
	character_cheer = true
	_show_character()


func _stat_block(shown: String, ratio: float, ink: Color) -> VBoxContainer:
	var block := VBoxContainer.new()
	block.add_theme_constant_override("separation", 2)
	var line := UiSkin.label(shown, 16, Color("1c140e"))
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	block.add_child(line)
	var bar := StatBar.new()
	bar.ratio = clampf(ratio, 0.0, 1.0)
	bar.ink = ink
	bar.custom_minimum_size = Vector2(0, 14)
	bar.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	block.add_child(bar)
	return block


func _character_entry(id: String) -> Dictionary:
	if id == "hero":
		return {"id": "hero", "name": "Hero", "hp": 360, "damage": 44, "cost": 0, "cooldown": 0.0, "speed": 250.0}
	var row: Dictionary = Catalog.find_in(roster, id)
	if row.is_empty():
		row = Catalog.find_in(Catalog.enemy_roster(), id)
	return row


func _character_name(id: String) -> String:
	var entry: Dictionary = _character_entry(id)
	return Tr.t(str(entry.get("name", id)))


func _ranked_character(id: String) -> bool:
	return id == "hero" or id in _skin_ids()


func _stat_pack(id: String) -> Dictionary:
	var entry: Dictionary = _character_entry(id)
	var rank := 1
	var factor := 1.0
	if _ranked_character(id):
		rank = _rank_of(id)
		factor = 1.0 + 0.05 * float(rank - 1)
	return {
		"rank": rank,
		"hp": maxi(0, int(round(float(entry.get("hp", 0)) * factor))),
		"damage": maxi(0, int(round(float(entry.get("damage", 0)) * factor))),
		"cost": int(entry.get("cost", 0)),
		"cooldown": float(entry.get("cooldown", 0.0)),
		"speed": float(entry.get("speed", 0.0)),
	}


func _group_of(id: String) -> Array:
	for group in _character_groups():
		var ids: Array = group["ids"]
		if ids.has(id):
			return ids
	return [id]


func _group_peaks(ids: Array) -> Dictionary:
	var hp := 1
	var damage := 1
	var cost := 1
	var speed := 1.0
	for raw in ids:
		var pack: Dictionary = _stat_pack(str(raw))
		hp = maxi(hp, int(pack["hp"]))
		damage = maxi(damage, int(pack["damage"]))
		cost = maxi(cost, int(pack["cost"]))
		speed = maxf(speed, float(pack["speed"]))
	return {"hp": hp, "damage": damage, "cost": cost, "speed": speed}


func _cooldown_line(id: String, cool: float) -> String:
	if id == "hero":
		return "The hero stays on the field."
	return "Cooldown  %ss" % _num(cool)


func _talent_line(id: String) -> String:
	if id == "hero":
		return "The hero walks every road, cuts with the sword, and shoots."
	var entry: Dictionary = _character_entry(id)
	var detail := str(entry.get("detail", ""))
	if detail != "":
		return detail
	if id == "boss":
		return _foe_skill(entry, "boss")
	return _foe_skill(entry, "road")


func _super_line(id: String) -> String:
	match id:
		"hero":
			return "Four skills. Explosion hits the spot you choose. Light smashing cuts a line. Freeze holds fighters still. Enhance lifts your fighters. Each one costs 45 value, then every skill waits 10 seconds."
		"sword":
			return "Nine bigger swords come out. Blood becomes three times, damage becomes three times, and speed becomes twice."
		"archer":
			return "One bigger archer comes out. Blood becomes twice, and the shot flies the whole road."
		"shield":
			return "One bigger shield comes out. Blood becomes three times, damage becomes twice, and speed becomes twice. A hit knocks one enemy back and holds them still for 1 second."
		"saber":
			return "One bigger saber comes out. Blood becomes three times. Every third hit opens a wide cut."
		"lancer":
			return "One bigger lancer comes out. Blood becomes three times, and the spear reaches twice as far. Every third hit throws three more thrusts."
		"berserker":
			return "The diamond calls one berserker, and the size stays the same. They stand back up twice. On the third life, a quarter of each hit comes back at the attacker."
		"horse":
			return "One bigger rider comes out. Blood becomes twice, and damage becomes twice."
		"suicide":
			return "Six bigger bombers come out on the hero's road. The blast becomes three times, and they run twice as fast."
		"assassin":
			return "One bigger assassin comes out. Blood, damage, and speed all become twice."
		"heal":
			return "One bigger healing caster comes out. Blood becomes twice, and one cast heals four allies."
		"level":
			return "One bigger leveling caster comes out. Blood becomes twice, and the lift becomes three times as strong."
		"walker":
			return "Ten bigger walkers come out: three on the upper road, four on the middle road, and three on the lower road. Blood becomes three times, damage becomes three times, and speed becomes twice."
		"runner":
			return "Nine bigger runners come out, three on each road. Blood becomes three times, damage becomes three times, and speed becomes twice."
		"herald":
			return "One bigger herald comes out on the hero's road. Blood becomes twice, and speed stays the same. It calls four walkers every 2 seconds. Every third call also brings two oni, then it waits 2 seconds and starts again."
		"viper":
			return "Three bigger vipers come out, one on each road. Blood, damage, and speed become twice. The bite holds for 4 seconds, and 55% of blows miss."
		"shell":
			return "One bigger shell comes out on the hero's road. Blood becomes three times, damage becomes twice, and speed becomes twice. Each hit knocks one enemy back and holds them dizzy for 1 second."
		"howler":
			return "One howler comes out for each fighter with a long reach, and each howler hits its own target. That hit deals four times damage. For 6 seconds after the call, every new long-reach fighter, including a leveling caster or a healing caster, draws one more howler."
		"storm":
			return "One bigger storm comes out on the hero's road. Blood becomes twice, damage becomes twice, and speed stays the same. The lightning holds fighters still for twice as long."
		"oni":
			return "One bigger oni comes out on the hero's road. Blood becomes twice, damage becomes twice, and speed stays the same. Each hit gives it back the same amount of blood."
		"elder":
			return "One bigger elder comes out on the hero's road. Blood becomes twice, damage becomes twice, and speed stays the same. It strikes only enemies."
		"glut":
			return "One bigger glut comes out on the hero's road. Blood becomes twice. It eats three enemy fighters, then sits for 5 seconds and heals the blood those three had."
		"moth":
			return "Three bigger moths come out on the hero's road. Blood becomes twice, and damage becomes twice."
		"brood":
			return "Three bigger broods come out, one on each road. Blood becomes twice, and damage becomes twice. Each one spits a web that lasts 4 seconds. Storm, fire, freezing, and water hit every webbed enemy for the same amount. When it dies, four lings crawl out where it fell."
		"knives":
			return "Nine bigger knives come out, three on each road. Blood becomes three times, damage becomes three times, and speed becomes twice."
		"firebow":
			return "One bigger firebow comes out on the hero's road. Blood becomes twice, and damage becomes twice. Each shot looses three arrows at once."
		"fan":
			return "One bigger fan comes out on the hero's road. Blood becomes twice. The gust also blows a berserker, and it blows once every 5 seconds."
		"ward":
			return "One bigger ward comes out on the hero's road. Blood becomes three times, damage becomes twice, and speed becomes twice. Each hit knocks one enemy back and holds them dizzy for 1 second."
		"javelin":
			return "One bigger javelin comes out on the hero's road. Blood becomes twice, and damage becomes twice. It throws lances until it dies, and each lance hits every enemy near where it lands."
		"drum":
			return "One bigger drum comes out on the hero's road. Blood becomes twice. The lift is half again as strong, and each beat heals six allies at once."
		"crow":
			return "Three bigger crows come out on the hero's road. Blood becomes twice, the later hits become twice, the first hit becomes four times, and speed becomes twice. When it dies, a smaller explosion hits nearby enemies."
		"cow":
			return "Ten bigger cows come out on the hero's road, one every half second. Blood becomes twice, the later hits become twice, the first hit becomes four times, and speed becomes twice. The first hit knocks one enemy back and holds them dizzy for half a second."
		"smog":
			return "One bigger smog comes out on the hero's road. Blood becomes twice. The smoke stays for 25 seconds. While it walks, it throws a smoke grenade every second onto a random road, and that grenade covers a quarter of the road."
		"buck":
			return "Six bigger bucks come out, two on each road. Blood becomes three times, damage becomes three times, and speed becomes twice."
		"scope":
			return "One bigger scope comes out on the hero's road. Blood becomes twice, and damage becomes twice. The shot reaches twice the normal long distance, it aims at the enemy there with the highest damage, and it fires every 2 seconds."
		"aria":
			return "One bigger aria comes out on the hero's road. Blood becomes twice. The song lifts allies the way a leveling caster does, and it also heals them the way a healing caster does."
		"bomber":
			return "Six bigger bombers come out on the hero's road. Blood stays the same, damage becomes three times, and speed becomes twice."
		_:
			return "No superpower."


func _skin_choices(id: String) -> Array:
	if not (id in _skin_ids()):
		return [{"sheet": false, "dress": "", "label": "Nothing"}]
	return [
		{"sheet": false, "dress": "", "label": "Nothing"},
		{"sheet": true, "dress": "", "label": "New skin"},
		{"sheet": false, "dress": "school", "label": "School uniform"},
		{"sheet": false, "dress": "night", "label": "Night coat"},
	]


func _worn_skin_index(id: String) -> int:
	var choices: Array = _skin_choices(id)
	var index := 0
	while index < choices.size():
		if _is_wearing_choice(id, choices[index]):
			return index
		index += 1
	return 0


func _skin_owned(id: String, choice: Dictionary) -> bool:
	var dress := str(choice.get("dress", ""))
	if dress == "night":
		var night_key := _night_key(id)
		return night_key != "" and bool(sheet_owned.get(night_key, false))
	if dress == "school":
		return bool(sheet_owned.get(_school_key(id), false))
	if bool(choice.get("sheet", false)):
		return bool(sheet_owned.get(id, false))
	return true


func _is_wearing_choice(id: String, choice: Dictionary) -> bool:
	var dress := str(choice.get("dress", ""))
	var night_key := _night_key(id)
	if dress == "night":
		return night_key != "" and bool(sheet_worn.get(night_key, false))
	if dress == "school":
		return bool(sheet_worn.get(_school_key(id), false))
	if bool(choice.get("sheet", false)):
		return bool(sheet_worn.get(id, false))
	var school_on := bool(sheet_worn.get(_school_key(id), false))
	var night_on := night_key != "" and bool(sheet_worn.get(night_key, false))
	var fancy_on := id == "hero" and _fancy_worn() != ""
	return not bool(sheet_worn.get(id, false)) and not school_on and not night_on and not fancy_on


func _commit_wear(id: String, sheet: bool, dress: String) -> bool:
	if dress == "night":
		var night_key := _night_key(id)
		if night_key == "" or not bool(sheet_owned.get(night_key, false)):
			return false
		_clear_worn_for(id)
		sheet_worn[night_key] = true
	elif dress == "school":
		var school_key := _school_key(id)
		if not bool(sheet_owned.get(school_key, false)):
			return false
		_clear_worn_for(id)
		sheet_worn[school_key] = true
	elif sheet:
		if not bool(sheet_owned.get(id, false)):
			return false
		_clear_worn_for(id)
		sheet_worn[id] = true
		if id == "saber":
			saber_worn = "none"
	elif Armory.is_fancy(dress):
		var fancy_key := "hero_" + dress
		if id != "hero" or not bool(sheet_owned.get(fancy_key, false)):
			return false
		_clear_worn_for(id)
		sheet_worn[fancy_key] = true
	else:
		_clear_worn_for(id)
		if id == "saber":
			saber_worn = "none"
	_apply_skins()
	_save_progress()
	return true


func _skin_block(id: String) -> VBoxContainer:
	var block := VBoxContainer.new()
	block.add_theme_constant_override("separation", 8)
	var title := UiSkin.label(_skin_title(id), 22, Color("1c140e"))
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	block.add_child(title)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 18)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	block.add_child(row)
	row.add_child(_wear_column(id, false, false, ""))
	row.add_child(_wear_column(id, true, false, ""))
	row.add_child(_wear_column(id, false, false, "school"))
	row.add_child(_wear_column(id, false, false, "night"))
	return block


func _wear_column(id: String, sheet: bool, navy: bool, dress: String = "") -> VBoxContainer:
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	column.custom_minimum_size = Vector2(176, 0)
	var stage := SkinPreview.new()
	stage.kind = id
	stage.sheet = sheet and dress == ""
	stage.navy = navy
	stage.dress = dress
	column.add_child(_preview_well(stage, 176, 148))
	var heading := "Nothing"
	if dress == "night":
		heading = "Night coat"
	elif dress == "school":
		heading = "School uniform"
	elif sheet:
		heading = "New skin"
	var label := UiSkin.label(heading, 16, Color("1c140e"))
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(label)
	var owned := true
	var wearing := false
	var night_key := _night_key(id)
	if dress == "night":
		owned = night_key != "" and bool(sheet_owned.get(night_key, false))
		wearing = night_key != "" and bool(sheet_worn.get(night_key, false))
	elif dress == "school":
		owned = bool(sheet_owned.get(_school_key(id), false))
		wearing = bool(sheet_worn.get(_school_key(id), false))
	elif sheet:
		owned = bool(sheet_owned.get(id, false))
		wearing = bool(sheet_worn.get(id, false))
	else:
		wearing = not bool(sheet_worn.get(id, false)) and not bool(sheet_worn.get(_school_key(id), false)) and not bool(sheet_worn.get(night_key, false))
		if id == "hero" and _fancy_worn() != "":
			wearing = false
	var caption := "Wearing this"
	var color := Color("f6c445")
	if not owned:
		caption = "In the shop"
		color = Color("a9b8c9")
		wearing = false
	elif not wearing:
		caption = "Wear this"
		color = Color("f6c445")
	else:
		color = Color("2e8b57")
	var button := _menu_button(caption, color, _wear_choice.bind(id, sheet, navy, dress), 168, 15)
	button.disabled = wearing or not owned
	if not owned:
		_solid_disabled(button, Color("a9b8c9"), Color("3e4a57"))
	elif wearing:
		_solid_disabled(button, Color("2e8b57"), Color("e8f6ee"))
	column.add_child(button)
	return column


func _wear_choice(id: String, sheet: bool, navy: bool, dress: String = "") -> void:
	if navy:
		return
	if not _commit_wear(id, sheet, dress):
		return
	_keep_skin_place()


func _keep_shop_place() -> void:
	_reopen_at_scroll(_show_shop)


func _keep_skin_place() -> void:
	_reopen_at_scroll(_show_skin)


func _reopen_at_scroll(show_page: Callable) -> void:
	var scroller := _find_scroll(self)
	var kept := 0
	if scroller != null:
		kept = scroller.scroll_vertical
	show_page.call()
	if kept <= 0:
		return
	var fresh := _find_scroll(self)
	if fresh == null:
		return
	_restore_list_scroll(fresh, kept, 0)


func _restore_list_scroll(fresh: ScrollContainer, kept: int, tries: int) -> void:
	if not is_instance_valid(fresh) or kept <= 0:
		return
	var child_h := 0.0
	if fresh.get_child_count() > 0:
		var child := fresh.get_child(0) as Control
		if child != null:
			child_h = child.size.y
	var bar := fresh.get_v_scroll_bar()
	var limit := 0
	if bar != null:
		limit = int(bar.max_value - bar.page)
		if limit < 0:
			limit = 0
	if fresh.size.y > 1.0 and child_h > fresh.size.y and limit >= kept:
		fresh.scroll_vertical = kept
		if fresh.scroll_vertical == kept:
			return
	if tries >= 12:
		fresh.scroll_vertical = kept
		return
	var tree := get_tree()
	if tree == null:
		return
	tree.process_frame.connect(_restore_list_scroll.bind(fresh, kept, tries + 1), CONNECT_ONE_SHOT)


func _clear_worn_for(id: String) -> void:
	if id == "hero":
		_clear_hero_worn()
		return
	sheet_worn.erase(id)
	sheet_worn.erase(_school_key(id))
	var code := Painter.night_code(id)
	if code != "":
		sheet_worn.erase(code)


func _clear_hero_worn() -> void:
	var drop: PackedStringArray = PackedStringArray()
	for key in sheet_worn.keys():
		var id := str(key)
		if id == "hero" or id.begins_with("hero_"):
			drop.append(id)
	for gone in drop:
		sheet_worn.erase(gone)


func _apply_skins() -> void:
	Painter.saber_navy = false
	Painter.hero_dress = ""
	Painter.sheet_on.clear()
	Painter.school_on.clear()
	Painter.night_on.clear()
	var worn_keys: Array = sheet_worn.keys()
	for key in worn_keys:
		var id := str(key)
		if id == "hero_nc":
			Painter.hero_dress = "night"
		else:
			var night_who := Painter.night_kind(id)
			if night_who != "":
				Painter.night_on[night_who] = true
	for school_key in worn_keys:
		var school_id := str(school_key)
		if school_id == "hero_school":
			if Painter.hero_dress != "night":
				Painter.hero_dress = "school"
				Painter.school_on["hero"] = true
		elif school_id.ends_with("_u") and _known_skin(school_id):
			var base := school_id.substr(0, school_id.length() - 2)
			if bool(Painter.night_on.get(base, false)):
				continue
			if base == "hero" and Painter.hero_dress == "night":
				continue
			Painter.school_on[base] = true
	for sheet_key in worn_keys:
		var sheet_id := str(sheet_key)
		if not (sheet_id in _skin_ids()):
			continue
		if sheet_id == "hero":
			if Painter.hero_dress == "":
				Painter.sheet_on["hero"] = true
		elif bool(Painter.night_on.get(sheet_id, false)) or bool(Painter.school_on.get(sheet_id, false)):
			continue
		else:
			Painter.sheet_on[sheet_id] = true
	var fancy := _fancy_worn()
	if fancy != "":
		Painter.hero_dress = fancy
		Painter.sheet_on.erase("hero")


func _show_levels() -> void:
	screen = "levels"
	var box := _open_page("Choose a level")
	var scroll := _vscroll()
	box.add_child(scroll)
	var list := VBoxContainer.new()
	list.add_theme_constant_override("separation", 8)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)
	for n in Levels.count():
		var rules: Dictionary = Levels.level(n + 1)
		var index := int(rules["index"])
		var open := index <= unlocked
		var text := "%d   %s" % [index, str(rules["name"])]
		if open:
			text += "\n" + str(rules["blurb"])
		else:
			text += "\nLocked"
		var button := _menu_button(text, Color("f6c445") if open else Color("a9b8c9"), _pick_level.bind(index))
		button.disabled = not open
		if not open:
			_solid_disabled(button, Color("a9b8c9"), Color("3e4a57"))
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.clip_text = false
		button.custom_minimum_size = Vector2(0, 124)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		list.add_child(button)
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _pick_level(index: int) -> void:
	if index > unlocked or index < 1:
		return
	chosen_level = index
	foe_return = true
	auto_line = ""
	_show_foes()


func _show_foes() -> void:
	if _maybe_demo():
		return
	screen = "foe"
	if not picking_duel:
		_prepare_loadout()
	var rules: Dictionary = Levels.level(chosen_level)
	var box := _open_page("Level %d · %s" % [int(rules["index"]), str(rules["name"])])
	var intro := UiSkin.label("These fighters are on the other road. Press a name to read one.", 16, Color("2c2118"))
	intro.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(intro)
	var scroll := _vscroll()
	box.add_child(scroll)
	var list := VBoxContainer.new()
	list.add_theme_constant_override("separation", 8)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)
	for band in _foe_bands(chosen_level):
		var when_text := str(band["when"])
		if when_text != "":
			var when := UiSkin.label(when_text, 20, Color("6b3a32"))
			when.mouse_filter = Control.MOUSE_FILTER_IGNORE
			list.add_child(when)
		for row in band["rows"]:
			list.add_child(_foe_row(str(row["id"]), str(row["kind"])))
	if not picking_duel and chosen_level >= 1 and chosen_level <= cleared:
		_refresh_auto()
		var stake := _pay_of(chosen_level)
		var source := "from your last clear" if level_pay.has(chosen_level) else "of this level"
		var note := Tr.t("%d left. One press pays the %d coins %s." % [auto_left, stake, source])
		if auto_left < AUTO_STOCK:
			note += " " + Tr.t(_auto_wait_text())
		var hint := UiSkin.label(note, 16, Color("2c2118"))
		hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		box.add_child(hint)
		if auto_line != "":
			var result := UiSkin.label(auto_line, 18, Color("6b3a32"))
			result.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			box.add_child(result)
		var finish := _menu_button("Automatic finish", Color("f6c445"), _auto_finish, 280, 18)
		finish.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(finish)
	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 12)
	box.add_child(actions)
	var back := _menu_button("Back", Color("e6c36a"), _show_levels)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	actions.add_child(back)
	var choose := _menu_button("Choose fighters", Color("f6c445"), _show_select, 220, 18)
	actions.add_child(choose)
	if _squad_ok():
		actions.add_child(_menu_button("Start battle", Color("f6c445"), _begin_from_select, 220, 18))


func _foe_row(id: String, kind: String) -> HBoxContainer:
	var entry := _foe_entry(id, kind)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	row.alignment = BoxContainer.ALIGNMENT_BEGIN
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var portrait := _foe_portrait(str(entry.get("paint", id)), 128, 136)
	row.add_child(portrait)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 2)
	row.add_child(column)
	var name_button := _menu_button(str(entry.get("name", id)), Color("fff6e4"), _show_foe_detail.bind(id, kind), 360, 20)
	name_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_child(name_button)
	var facts := UiSkin.label("Blood %d · Damage %d" % [int(entry.get("hp", 0)), int(entry.get("damage", 0))], 15, Color("2c2118"))
	facts.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(facts)
	return row


func _foe_portrait(kind: String, wide: float, tall: float) -> Portrait:
	var portrait := Portrait.new()
	portrait.kind = kind
	portrait.fit = true
	portrait.custom_minimum_size = Vector2(wide, tall)
	portrait.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return portrait


func _show_foe_detail(id: String, kind: String) -> void:
	screen = "foe_detail"
	var entry := _foe_entry(id, kind)
	var box := _open_page(str(entry.get("name", id)))
	var where := UiSkin.label("Level %d · %s" % [chosen_level, str(Levels.level(chosen_level)["name"])], 16, Color("6b3a32"))
	where.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(where)
	var frame := CenterContainer.new()
	frame.custom_minimum_size = Vector2(0, 150)
	frame.add_child(_foe_portrait(str(entry.get("paint", id)), 220, 140))
	box.add_child(frame)
	var scroll := _vscroll()
	box.add_child(scroll)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(column)
	var body := UiSkin.label(_foe_detail_text(entry, kind), 18, Color("2c2118"))
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(body)
	var pad := Control.new()
	pad.custom_minimum_size = Vector2(0, 8)
	pad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(pad)
	scroll.resized.connect(_fit_scroll_label.bind(scroll, body))
	var back := _menu_button("Back", Color("e6c36a"), _show_foes)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _foe_bands(level_index: int) -> Array:
	var rules: Dictionary = Levels.level(level_index)
	var seen: Dictionary = {}
	var bands: Array = []
	_collect_band(bands, seen, "", BattleScript.enemy_ids(level_index, rules, 0.0))
	if bool(seen.get("brood", false)):
		bands.append({"when": "When Brood dies", "rows": [{"id": "ling", "kind": "road"}]})
	var lesson := str(rules.get("lesson", ""))
	if lesson != "":
		bands.append({"when": "When their gate breaks", "rows": [{"id": lesson, "kind": "lesson"}]})
	elif bool(rules.get("boss", false)):
		bands.append({"when": "When their gate breaks", "rows": [{"id": "boss", "kind": "boss"}]})
	return bands


func _collect_band(bands: Array, seen: Dictionary, when: String, ids: Array) -> void:
	var rows: Array = []
	for id in ids:
		var key := str(id)
		if bool(seen.get(key, false)):
			continue
		seen[key] = true
		rows.append({"id": key, "kind": "road"})
	if rows.is_empty():
		return
	bands.append({"when": when, "rows": rows})


func _foe_entry(id: String, kind: String) -> Dictionary:
	var rules: Dictionary = Levels.level(chosen_level)
	if kind == "lesson":
		var lesson := Catalog.lesson_foe(id, chosen_level)
		if lesson.is_empty():
			return {"id": id, "name": id, "paint": id, "hp": 1, "damage": 1}
		return lesson
	if kind == "boss":
		var boss := Catalog.find_in(Catalog.enemy_roster(), "boss")
		if boss.is_empty():
			return {"id": "boss", "name": "General", "paint": "general", "hp": 1000, "damage": 200}
		boss = boss.duplicate()
		if str(rules.get("faction", "")) == "human":
			boss["paint"] = "general"
			boss["name"] = "General"
		return boss
	var entry := Catalog.find_in(Catalog.enemy_roster(), id)
	if entry.is_empty():
		return {"id": id, "name": id, "paint": id, "hp": 1, "damage": 1}
	return BattleScript.faced_enemy(entry, rules)


func _foe_detail_text(entry: Dictionary, kind: String) -> String:
	var distance := float(entry.get("engage", 0.0))
	var reach := float(entry.get("reach", 0.0))
	var speed := float(entry.get("speed", 0.0))
	var lines: PackedStringArray = PackedStringArray()
	lines.append(Tr.t("Blood  %d" % int(entry.get("hp", 0))))
	lines.append(Tr.t("Damage  %d" % int(entry.get("damage", 0))))
	lines.append(Tr.t("Attacking distance  %s · %s. How close a foe must be before this one steps in." % [_num(distance), _reach_words(distance)]))
	lines.append(Tr.t("Attacking range  %s · %s. How far the blow itself lands." % [_num(reach), _reach_words(reach)]))
	lines.append(Tr.t("Speed  %s · %s" % [_num(speed), _speed_word(speed)]))
	lines.append(Tr.t("Time between strikes  %ss" % _num(float(entry.get("interval", 0.0)))))
	var foe_id := str(entry.get("id", ""))
	if kind == "road" and foe_id != "ling":
		lines.append(Tr.t("The other gate spends %d value, then waits %ss." % [int(entry.get("cost", 0)), _num(float(entry.get("cooldown", 0.0)))]))
	if int(entry.get("bounty", 0)) > 0 and kind != "boss":
		lines.append(Tr.t("Beating one pays %d value." % int(entry.get("bounty", 0))))
	lines.append("")
	lines.append(Tr.t("Special skill"))
	lines.append(Tr.t(_foe_skill(entry, kind)))
	return "\n".join(lines)


func _reach_words(value: float) -> String:
	if value >= 1000.0:
		return "the whole road"
	if value >= 300.0:
		return "long"
	if value >= 140.0:
		return "mid"
	return "short"


func _speed_word(value: float) -> String:
	if value < 40.0:
		return "slow"
	if value < 80.0:
		return "steady"
	if value < 120.0:
		return "quick"
	return "fast"


func _foe_skill(entry: Dictionary, kind: String) -> String:
	var id := str(entry.get("id", ""))
	if kind == "lesson":
		return "Nine of these walk out when the gate breaks, three on each road. Kill all nine and this call is yours. The numbers above are what those nine have."
	if kind == "boss" or id == "boss":
		return "Walks out when the gate breaks. The level ends when this one dies."
	match id:
		"walker":
			return "Walks one road and strikes one fighter at short range."
		"runner":
			return "Faster than a walker, and the next blow comes sooner."
		"howler":
			return "Hangs behind its castle. Only an archer can hit it there. It swings once for %d from behind the castle onto a fighter with a long reach, including an archer, a leveling caster, or a healing caster, then stays on the road. That swing deals double against a long reach." % int(entry.get("swing", 0))
		"viper":
			return "The bite holds one fighter still for 2 seconds. For a short time they cannot move or attack, and they hold the hurt pose until it ends. A healing caster can clear it. If two fighters are in front, it bites the one who hits harder and does not hold them. Most blows miss the viper."
		"storm":
			return "Waits, then lightning hits the fighter in front and jumps to four others, one by one. After five of those strikes, the next one hits every enemy on every road and the lightning links them all. For a short time they cannot move or attack, and they hold the hurt pose until it ends."
		"herald":
			return "Deals no damage. It has a long reach. When an enemy enters that reach, it calls two walkers where it stands, every 2 seconds. Those calls pay no value when they fall."
		"shell":
			return "Slow, hits softly, and carries a great deal of blood."
		"oni":
			return "A heavy blow that hits everyone in range on its road. Slow, and very hard to bring down."
		"moth":
			return "Flies on one road. A short weapon cannot hit it, and those fighters stop beneath it, though they still fight a closer fighter on the ground."
		"elder":
			return "Appears somewhere on the road, strikes whoever is nearest, friend or foe, and fades after 15 seconds. Many blows miss Elder."
		"glut":
			return "Very slow. It eats the fighter in front, except a berserker or a flyer, then sits for 5 seconds and heals. The bite deals %d. It deals no ordinary damage." % int(entry.get("chew", 0))
		"brood":
			return "Bites one fighter. When it dies, three quick Lings crawl out."
		"ling":
			return "A small fast biter that crawls out of Brood. It does not split again."
		"knives":
			return "Matches the sword soldier. One target, at short range."
		"bomber":
			return "Fragile. The hit is heavy, and it strikes the berserker when one is alive."
		"firebow":
			return "Thin blood and a hard shot, then fire stays on that spot for 3 seconds and deals %d." % int(entry.get("burn", 0))
		"fan":
			return "Thin blood. The hit stays at 3. Once every %s seconds it blows its road. The gust hits only the other side, pushing those fighters in front of it back by a quarter of the road. A berserker ignores the gust and covers the fighters behind him. The gust also stretches any fire or ice and keeps it burning 2 seconds longer. On that road it blows away smoke laid by the other side, and the road stays clear until the fan blows again. Smoke laid by a teammate spreads across the whole road. Each road holds at most two." % _num(float(entry.get("interval", 10.0)))
		"ward":
			return "A great shield and a great deal of blood. The hit stays at 5."
		"javelin":
			return "Throws five lances in an arc, each a heavy hit, then fights up close with a sword. The sword deals %d." % int(entry.get("sword", 0))
		"drum":
			return "Deals no damage. It lifts three allies at once, the way a leveling caster lifts one."
		"crow":
			return "Waits %s seconds, then the first strike deals %d. After that it fights up close like the horse rider." % [_num(float(entry.get("roost_time", 3))), int(entry.get("opening", 0))]
		"cow":
			return "Waits %s seconds, then the first charge deals %d. After that it fights up close, slower and softer than the crow." % [_num(float(entry.get("roost_time", 4))), int(entry.get("opening", 0))]
		"smog":
			return "Deals no damage. Smoke follows where it walks and hides that stretch for 15 seconds. A teammate's fan on that road spreads the smoke across the whole road. An enemy fan's gust blows it away."
		"buck":
			return "Fires a shotgun once a second, four times, then reloads for 2 seconds. The shot reaches 100."
		"scope":
			return "Fires one long heavy shot every 3 seconds, and has little blood."
		"aria":
			return "Deals no damage. The song lifts every ally on every road at once, at half the strength of a leveling caster. A second song does not stack."
		_:
			return "Strikes one fighter on its own road."


func _mount_card(left: int, right: int, top: int, bottom: int) -> VBoxContainer:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)
	var festive := SceneryScript.Festive.new()
	festive.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(festive)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_theme_constant_override("margin_left", left)
	margin.add_theme_constant_override("margin_right", right)
	margin.add_theme_constant_override("margin_top", top)
	margin.add_theme_constant_override("margin_bottom", bottom)
	root.add_child(margin)
	var panel := PanelContainer.new()
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.clip_contents = true
	panel.add_theme_stylebox_override("panel", UiSkin.card())
	margin.add_child(panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_child(box)
	return box


func _open_page(heading: String, as_written: bool = false, with_title: bool = true) -> VBoxContainer:
	_clear_screens()
	var box := _mount_card(36, 36, 22, 14)
	if not with_title:
		return box
	var shown := heading
	if not as_written:
		shown = Tr.t(heading)
	var title := UiSkin.label("", 32, Color("f2c14e"))
	title.text = shown
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title.add_theme_constant_override("outline_size", 8)
	title.add_theme_color_override("font_outline_color", Color("7a4a16"))
	box.add_child(title)
	return box


func _fit_scroll_label(scroll: ScrollContainer, body: Label) -> void:
	var width := scroll.size.x - 16.0
	if width < 40.0:
		return
	if body.custom_minimum_size.x > 0.0 and absf(body.custom_minimum_size.x - width) < 24.0:
		return
	body.custom_minimum_size.x = width


func _show_select() -> void:
	screen = "select"
	duel_sent = false
	_clear_screens()
	card_panels.clear()
	var box := _mount_card(24, 24, 14, 12)
	var rules: Dictionary = Levels.level(chosen_level)
	var heading := "1 vs 1" if picking_duel else "Level %d · %s" % [int(rules["index"]), str(rules["name"])]
	var title := UiSkin.label(heading, 32, Color("f2c14e"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_constant_override("outline_size", 6)
	title.add_theme_color_override("font_outline_color", Color("7a4a16"))
	box.add_child(title)
	var choose := UiSkin.label("Choose 6" if _squad_need() == 6 else "Call who you have learned", 18, Color("3a2a22"))
	choose.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(choose)
	var tip_line := _duel_terms_line() if picking_duel else "The sword holds the road. A lesson adds the soldier you just survived."
	var tip := UiSkin.label(tip_line, 15, Color("6b3a32"))
	tip.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tip.autowrap_mode = TextServer.AUTOWRAP_WORD
	box.add_child(tip)
	var scroll := _vscroll()
	box.add_child(scroll)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	grid.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	scroll.add_child(grid)
	_prepare_loadout()
	for entry in _shown_roster():
		grid.add_child(_make_card(entry))
	count_label = UiSkin.label("", 16, Color("3a2a22"))
	count_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	count_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	box.add_child(count_label)
	detail_label = UiSkin.label("Tap a soldier to read what they do.", 15, Color("6b3a32"))
	detail_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	detail_label.autowrap_mode = TextServer.AUTOWRAP_WORD
	box.add_child(detail_label)
	var fav_row := HBoxContainer.new()
	fav_row.alignment = BoxContainer.ALIGNMENT_CENTER
	fav_row.add_theme_constant_override("separation", 12)
	box.add_child(fav_row)
	fav_row.add_child(_menu_button("Set favourites", Color("f6c445"), _set_favourites, 220, 18))
	fav_row.add_child(_menu_button("Favourites", Color("f6c445"), _apply_favourites, 220, 18))
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 12)
	box.add_child(row)
	row.add_child(_menu_button("Back", Color("f3e6c8"), _leave_select))
	if picking_duel:
		row.add_child(_menu_button("Leave", Color("6b3a32"), show_title, 180, 18))
	var start_text := "Ready" if picking_duel else "Start battle"
	start_button = _menu_button(start_text, Color("f6c445"), _begin_from_select)
	row.add_child(start_button)
	_refresh_cards()


func _make_card(entry: Dictionary) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(286, 108)
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var label := UiSkin.label(_card_text(entry), 14, Color("1c140e"))
	label.autowrap_mode = TextServer.AUTOWRAP_WORD
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(label)
	var id := str(entry["id"])
	panel.gui_input.connect(_on_card_input.bind(panel, id))
	card_panels[id] = panel
	return panel


func _card_text(entry: Dictionary) -> String:
	return "%s\n%d value · every %ss\n%d blood · %d damage\n%s" % [
		entry["name"],
		int(entry["cost"]),
		_num(float(entry["cooldown"])),
		int(entry["hp"]),
		int(entry["damage"]),
		_reach_line(entry),
	]


func _reach_line(entry: Dictionary) -> String:
	match str(entry["role"]):
		"ranged":
			return "Long reach · one target"
		"aoe":
			if str(entry["id"]) == "berserker":
				return "Stands across every road"
			return "Short blast · hits everyone there"
		"suicide":
			return "Rushes, then blasts short range"
		"assassin":
			return "Blinks past the line. Kills archers, healers, and level casters"
		"heal":
			return "Heals the weakest ally in front"
		"buff":
			return "Raises the strongest ally by 20%"
		_:
			if float(entry["reach"]) >= 140.0:
				return "Mid reach · one target"
			return "Short reach · one target"


func _num(value: float) -> String:
	if is_equal_approx(value, int(value)):
		return str(int(value))
	return "%.1f" % value


func _on_card_input(event: InputEvent, panel: Control, id: String) -> void:
	if duel_sent:
		return
	if not (event is InputEventMouseButton):
		return
	var press := event as InputEventMouseButton
	if press.button_index != MOUSE_BUTTON_LEFT or press.pressed:
		return
	if _list_ate_tap(panel):
		return
	_toggle(id)


func _list_ate_tap(start: Node) -> bool:
	var node: Node = start
	while node != null:
		if node.has_method("scroll_ate_tap"):
			return bool(node.call("scroll_ate_tap"))
		node = node.get_parent()
	return false


func _toggle(id: String) -> void:
	Sfx.play("click", 1.0, -4.0)
	last_id = id
	if loadout.has(id):
		loadout.erase(id)
	elif loadout.size() < 6:
		loadout.append(id)
	_refresh_cards()


func _refresh_cards() -> void:
	for id in card_panels.keys():
		var selected: bool = loadout.has(id)
		var cloth: Color = Painter.look(str(id))["cloth"]
		var bg := Color("fff8ea") if selected else Color("f3e6c8")
		var border := Color("e6c36a") if selected else cloth.darkened(0.15)
		card_panels[id].add_theme_stylebox_override("panel", UiSkin.panel(bg, border, 12, 5 if selected else 3))
	if count_label != null:
		if _squad_need() == 6:
			count_label.text = Tr.t("Chosen %d / 6" % loadout.size())
		else:
			count_label.text = Tr.t("Chosen %d" % loadout.size())
		if _squad_ok() and not loadout.is_empty():
			count_label.text += "  ·  " + _loadout_names()
	if detail_label != null:
		if last_id == "":
			detail_label.text = Tr.t("Tap a soldier to read what they do. Tap a chosen soldier again to remove them.")
		else:
			var entry := Catalog.find_in(roster, last_id)
			detail_label.text = Tr.t(str(entry["detail"]))
	if start_button != null:
		start_button.disabled = not _squad_ok()
		if start_button.disabled:
			_solid_disabled(start_button, Color("a9b8c9"), Color("3e4a57"))
		else:
			UiSkin.apply(start_button, Color("f6c445"), 22, Color("5c3b12"))
	if picking_duel and duel_sent and count_label != null:
		count_label.text = Tr.t("Waiting for the other ninja.")


func _loadout_names() -> String:
	var names: PackedStringArray = PackedStringArray()
	for id in loadout:
		var entry := Catalog.find_in(roster, str(id))
		names.append(Tr.t(str(entry["short"])))
	return "  ".join(names)


func _squad_need() -> int:
	if picking_duel:
		return 6
	return mini(6, Story.known_ids(cleared).size())


func _squad_ok() -> bool:
	if duel_sent:
		return false
	if _squad_need() >= 6:
		return loadout.size() == 6
	return loadout.size() >= 1


func _allowed_ids() -> Array:
	if not picking_duel:
		var known: Array = Story.known_ids(cleared)
		if absorber_level >= 1 and not known.has("absorber"):
			known.append("absorber")
		return known
	var ids: Array = []
	for entry in roster:
		var id := str(entry.get("id", ""))
		if id == "" or (id == "absorber" and absorber_level < 1):
			continue
		ids.append(id)
	return ids


func _shown_roster() -> Array:
	var allowed: Array = _allowed_ids()
	var out: Array = []
	for entry in roster:
		if allowed.has(str(entry.get("id", ""))):
			out.append(entry)
	return out


func _prepare_loadout() -> void:
	var allowed: Array = _allowed_ids()
	var kept: Array = []
	for id in loadout:
		var key := str(id)
		if allowed.has(key) and not kept.has(key):
			kept.append(key)
	if not picking_duel and allowed.size() <= 6:
		loadout = allowed.duplicate()
		return
	loadout = kept
	if loadout.is_empty() and allowed.has("sword"):
		loadout.append("sword")


func _player_id(id: String) -> bool:
	if id == "" or id.find(".") >= 0 or id.find(",") >= 0 or id.find(":") >= 0:
		return false
	return not Catalog.find_in(roster, id).is_empty()


func _read_favourites(raw: String) -> void:
	var kept: Array = []
	if raw != "":
		var pieces: PackedStringArray = raw.split(".", false)
		for piece in pieces:
			var id: String = str(piece).strip_edges()
			if _player_id(id) and not kept.has(id):
				kept.append(id)
			if kept.size() >= 6:
				break
	favourites = kept


func _trim_favourites() -> void:
	_read_favourites(_pack_favourites())


func _pack_favourites() -> String:
	var parts: PackedStringArray = PackedStringArray()
	for id in favourites:
		var key: String = str(id)
		if _player_id(key) and not parts.has(key):
			parts.append(key)
		if parts.size() >= 6:
			break
	return ".".join(parts)


func _set_favourites() -> void:
	favourites = []
	for id in loadout:
		var key: String = str(id)
		if _player_id(key) and not favourites.has(key):
			favourites.append(key)
		if favourites.size() >= 6:
			break
	_save_progress()
	if detail_label == null:
		return
	if favourites.is_empty():
		detail_label.text = Tr.t("Favourites cleared.")
	else:
		detail_label.text = Tr.t("Favourites saved.")


func _apply_favourites() -> void:
	var allowed: Array = _allowed_ids()
	var cap := _squad_need()
	var picked: Array = []
	for id in favourites:
		var key: String = str(id)
		if not allowed.has(key) or picked.has(key):
			continue
		picked.append(key)
		if picked.size() >= cap:
			break
	if picked.is_empty():
		if detail_label != null:
			detail_label.text = Tr.t("No favourites can join this fight.")
		return
	loadout = picked
	_refresh_cards()


func _begin_from_select() -> void:
	if not _squad_ok():
		return
	Sfx.play("click", 1.1, -4.0)
	if picking_duel:
		_ready_duel()
		return
	_start_battle(loadout, "")


func _leave_select() -> void:
	if picking_duel:
		_show_duel()
		return
	if foe_return:
		_show_foes()
		return
	_show_levels()


func _start_battle(chosen: Array, mode: String = "", level_index: int = 0) -> void:
	if level_index >= 1:
		chosen_level = level_index
	loadout = chosen.duplicate()
	if mode == "" and _begin_intro():
		return
	_launch_battle(mode)


func _launch_battle(mode: String) -> void:
	if mode == "" and not _harness():
		var squads: Array = [{"ids": loadout.duplicate(), "pack": {}, "session": true}]
		load_fight(Callable(self, "_open_battle").bind(mode), squads)
		return
	_open_battle(mode)


# Show the loading page, prepare this fight, then open it.
# squads entries are { "ids": soldier ids, "pack": worn sheets, "session": use skins already worn }.
# Level start, rematch, the next level's fight, and 1 vs 1 all call this. A later mode can too.
func load_fight(then: Callable, squads: Array, poster: String = "battle") -> void:
	_clear_screens()
	_drop_battle()
	screen = "loading"
	var gate: Control = FightGateScript.new()
	gate.name = "FightGate"
	gate.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(gate)
	gate.open(squads, then, poster)


func _open_battle(mode: String) -> void:
	screen = "battle"
	_clear_screens()
	_drop_battle()
	var battle = BattleScript.new()
	add_child(battle)
	battle.rank_mode = "own"
	battle.rank_left = _rank_dictionary()
	battle.rank_right = {}
	_arm_battle(battle)
	battle.start(loadout, mode, chosen_level)


func _begin_intro() -> bool:
	var pages: Array = Story.intro_panels(chosen_level)
	var id := Story.intro_id(chosen_level)
	if pages.is_empty() or _story_seen(id):
		return false
	_clear_screens()
	_drop_battle()
	screen = "story"
	_play_manga(pages, func() -> void:
		_mark_story(id)
		_launch_battle("")
	)
	return true


func play_clear_story(level_index: int, after: Callable) -> bool:
	var pages: Array = Story.outro_panels(level_index)
	var id := Story.outro_id(level_index)
	if pages.is_empty() or _story_seen(id):
		return false
	screen = "story"
	_play_manga(pages, func() -> void:
		_mark_story(id)
		screen = "battle"
		after.call()
	)
	return true


func _play_manga(pages: Array, after: Callable) -> void:
	_drop_story()
	story_layer = CanvasLayer.new()
	story_layer.layer = 40
	add_child(story_layer)
	var manga = MangaScript.new()
	manga.set_anchors_preset(Control.PRESET_FULL_RECT)
	story_layer.add_child(manga)
	manga.done.connect(func() -> void:
		_drop_story()
		after.call()
	)
	manga.open(pages)


func _drop_story() -> void:
	Sfx.stop_mood()
	if story_layer != null and is_instance_valid(story_layer):
		story_layer.queue_free()
	story_layer = null


func _story_seen(id: String) -> bool:
	if id == "" or id.begins_with("nv:"):
		return false
	return bool(story_seen.get(id, false))


func _mark_story(id: String) -> void:
	if id == "":
		return
	story_seen[id] = true
	_save_progress()


func rematch() -> void:
	Engine.time_scale = 1.0
	if Net.role != "":
		Net.announce_rematch()
		return
	if _offer_skill(Callable(self, "rematch")):
		return
	_start_battle(loadout, "")


func change_squad() -> void:
	Engine.time_scale = 1.0
	if Net.role != "":
		Net.announce_reselect()
		return
	if _offer_skill(Callable(self, "change_squad")):
		return
	_drop_battle()
	foe_return = false
	_show_select()


func show_title() -> void:
	Engine.time_scale = 1.0
	_drop_battle()
	picking_duel = false
	duel_sent = false
	duel_started = false
	terms_known = false
	duel_mode = duel_choice
	if Net.role != "" or Net.live:
		Net.close_match()
	if _offer_skill(Callable(self, "show_title")):
		return
	_show_menu()


func next_level() -> void:
	Engine.time_scale = 1.0
	if _offer_skill(Callable(self, "next_level")):
		return
	var nxt := _next_index()
	if nxt < 1:
		show_title()
		return
	chosen_level = nxt
	_drop_battle()
	foe_return = true
	_show_foes()


func _drop_battle() -> void:
	var doomed: Array = []
	for child in get_children():
		if child.get_script() == BattleScript:
			doomed.append(child)
	for child in doomed:
		remove_child(child)
		child.queue_free()


func _next_index() -> int:
	if cleared < 1 or cleared >= Levels.count():
		return 0
	return cleared + 1


func note_clear(level_index: int, elapsed: float = 0.0) -> void:
	var was_open := _duel_is_open()
	var opened := mini(Levels.count(), level_index + 1)
	var changed := false
	var first_clear := level_index > cleared
	if level_index > cleared:
		cleared = level_index
		changed = true
		if not picking_duel and Story.known_ids(cleared).size() <= 6:
			loadout = Story.known_ids(cleared).duplicate()
	if opened > unlocked:
		unlocked = opened
		changed = true
	if _take_road_pay():
		changed = true
	if _note_rank(level_index, elapsed):
		changed = true
	if not was_open and _duel_is_open() and not duel_celebrated:
		duel_celebrate = true
		changed = true
	_grant_coins(level_index, elapsed)
	changed = true
	if first_clear and not bool(road_paid.get(level_index, false)):
		var gift: Dictionary = Armory.road_gift(level_index)
		if not gift.is_empty():
			_add_shards(str(gift.get("id", "")), "low", int(gift.get("count", 0)))
			road_paid[level_index] = true
	if first_clear and level_index >= 10 and level_index <= 70 and level_index % 10 == 0:
		if not skill_marks.has(level_index) and not _skill_choices().is_empty():
			skill_due = level_index
	if changed:
		_save_progress()


func _take_road_pay() -> bool:
	if unlocked <= diamond_paid:
		return false
	diamonds += ROAD_DIAMONDS * (unlocked - diamond_paid)
	diamond_paid = unlocked
	return true


func _grant_coins(level_index: int, elapsed: float) -> void:
	var base := 200 * maxi(1, level_index)
	var paid := base
	var band := "Within 6 minutes: the base amount"
	if elapsed <= 180.0:
		paid = base * 2
		band = "Within 3 minutes: double"
	elif elapsed <= 300.0:
		paid = int(round(float(base) * 1.5))
		band = "Within 5 minutes: half again"
	elif elapsed > 360.0:
		paid = int(base / 2)
		band = "Over 6 minutes: half"
	last_clear_time = elapsed
	last_clear_band = band
	last_clear_coins = paid
	level_pay[level_index] = paid
	coins = mini(20000000, coins + paid)


func _pay_of(level_index: int) -> int:
	if level_pay.has(level_index):
		return maxi(1, int(level_pay[level_index]))
	return 200 * maxi(1, level_index)


func _auto_gain(level_index: int) -> int:
	if level_index < 1 or level_index > cleared:
		return 0
	var room := 20000000 - coins
	var gained := mini(_pay_of(level_index), maxi(0, room))
	if gained > 0:
		coins += gained
	return gained


func _refresh_auto() -> void:
	var now: float = floor(Time.get_unix_time_from_system())
	auto_left = clampi(auto_left, 0, AUTO_STOCK)
	if auto_left >= AUTO_STOCK:
		auto_at = now
		return
	if auto_at <= 0.0:
		auto_at = now
		return
	var steps := int(floor((now - auto_at) / AUTO_WAIT))
	if steps <= 0:
		return
	auto_left = mini(AUTO_STOCK, auto_left + steps * AUTO_RETURN)
	if auto_left >= AUTO_STOCK:
		auto_at = now
	else:
		auto_at += float(steps) * AUTO_WAIT


func _auto_seconds() -> int:
	if auto_left >= AUTO_STOCK:
		return 0
	if auto_at <= 0.0:
		return int(AUTO_WAIT)
	var elapsed := Time.get_unix_time_from_system() - auto_at
	var remain := AUTO_WAIT - fmod(maxf(0.0, elapsed), AUTO_WAIT)
	if remain < 1.0:
		return 0
	return int(ceil(remain))


func _auto_wait_text() -> String:
	var left := _auto_seconds()
	if left <= 0:
		return "5 return now."
	if left >= 60:
		return "5 more in %d min." % int(ceil(float(left) / 60.0))
	return "5 more in %d sec." % left


func _auto_finish() -> void:
	if chosen_level < 1 or chosen_level > cleared:
		return
	_refresh_auto()
	if auto_left <= 0:
		auto_line = _auto_wait_text()
		_show_foes()
		return
	var gained := _auto_gain(chosen_level)
	if gained <= 0:
		auto_line = "The purse is full. Coins %d." % coins
		_show_foes()
		return
	auto_left -= 1
	auto_line = "The road paid +%d coins. %d left." % [gained, auto_left]
	Sfx.play("buff", 1.0, -4.0)
	_save_progress()
	_show_foes()


func _pack_pay() -> String:
	var parts: PackedStringArray = PackedStringArray()
	for key in level_pay.keys():
		var index := int(key)
		var paid := int(level_pay[key])
		if index >= 1 and index <= Levels.count() and paid > 0:
			parts.append("%d:%d" % [index, mini(paid, 20000000)])
	return ",".join(parts)


func _unpack_pay(raw: String) -> Dictionary:
	var out: Dictionary = {}
	for piece in raw.split(",", false):
		var bits: PackedStringArray = piece.split(":")
		if bits.size() != 2:
			continue
		var index := int(bits[0])
		var paid := int(bits[1])
		if index >= 1 and index <= Levels.count() and paid > 0:
			out[index] = mini(paid, 20000000)
	return out


func begin_hold() -> void:
	held_now = 0


func _hold_rate(level_index: int) -> float:
	return float(200 * maxi(1, level_index)) * 0.0025


func note_hold(level_index: int, delta: float) -> void:
	if level_index <= cleared or level_index < 1 or delta <= 0.0:
		return
	hold_fraction += _hold_rate(level_index) * delta
	hold_wait += delta
	var whole := int(floor(hold_fraction))
	if whole > 0:
		var room := 20000000 - coins
		var gained := mini(whole, maxi(0, room))
		hold_fraction -= float(whole)
		if gained > 0:
			coins += gained
			held_now += gained
			hold_dirty = true
	if hold_dirty and hold_wait >= 1.0:
		flush_hold()


func flush_hold() -> void:
	if not hold_dirty:
		return
	hold_dirty = false
	hold_wait = 0.0
	_save_progress()


func hold_hud(level_index: int) -> String:
	if level_index <= cleared or level_index < 1:
		return ""
	var rate := _hold_rate(level_index)
	var shown := str(int(rate))
	if not is_equal_approx(rate, float(int(rate))):
		shown = "%.1f" % rate
	var text := Tr.t("+%s coins each second" % shown)
	if held_now > 0:
		text += Tr.t(" · held %d" % held_now)
	return text


func held_line() -> String:
	if held_now <= 0:
		return ""
	return Tr.t("Held +%d coins before the gate fell." % held_now)


func coin_line() -> String:
	var line := ""
	if last_clear_coins > 0:
		line = Tr.t("Time %s. %s. +%d coins." % [_format_time(last_clear_time), last_clear_band, last_clear_coins])
	if held_now > 0:
		var held := Tr.t("Held +%d coins while the gate stood." % held_now)
		if line == "":
			return held
		return line + " " + held
	return line


func _rank_ids() -> Array:
	var ids: Array = ["hero", "gate", "income"]
	for id in Story.known_ids(cleared):
		if str(id) == "absorber":
			continue
		ids.append(str(id))
	return ids


func _rank_of(id: String) -> int:
	return clampi(int(upgrades.get(id, 1)), 1, 20)


func _rank_cost(rank: int) -> int:
	return 50 * rank * rank

# Coin refund is 50 * step * step for each rank bought on this page.
# Fighters, the castle, and income were never free. A skill unlock is a
# milestone at rank 1, not a coin step. Later milestone picks are not stored
# per skill, so those free raises fill the lowest ranks first, one layer at
# a time. Only the coin steps above that layer are refunded.
func _claimed_marks() -> int:
	var count := 0
	var step := 10
	while step <= 70:
		if skill_marks.has(step):
			count += 1
		step += 10
	return count


func _skill_free_steps() -> Dictionary:
	var free: Dictionary = {}
	var order: Array = ["ex", "ls", "fz", "en"]
	var owned := 0
	var fill := 0
	var id := ""
	while fill < order.size():
		id = str(order[fill])
		fill += 1
		if upgrades.has(id):
			free[id] = 0
			owned += 1
	var pool := _claimed_marks() - owned
	if pool < 0:
		pool = 0
	if free.is_empty() or pool <= 0:
		return free
	var have := 0
	var key := ""
	var scan := 0
	var placed := false
	var layer := 0
	while pool > 0 and layer < 19:
		placed = false
		scan = 0
		while scan < order.size():
			key = str(order[scan])
			scan += 1
			if not free.has(key):
				continue
			have = int(free[key])
			if have != layer or have >= _rank_of(key) - 1:
				continue
			free[key] = have + 1
			pool -= 1
			placed = true
		if not placed:
			layer += 1
	return free


func _curve_spent(rank: int, free_steps: int) -> int:
	var spent := 0
	var step := 1 + free_steps
	var top := rank
	if top > 20:
		top = 20
	if step < 1:
		step = 1
	while step < top:
		spent += _rank_cost(step)
		step += 1
	return spent


func _upgrade_refund() -> int:
	var free_map := _skill_free_steps()
	var total := 0
	for rank_id in _upgrade_ids():
		var key := str(rank_id)
		var free := 0
		if BattleScript.is_skill(key):
			free = int(free_map.get(key, 0))
		total += _curve_spent(_rank_of(key), free)
	return total


func _pack_ranks() -> String:
	var parts: PackedStringArray = PackedStringArray()
	for id in _rank_ids():
		var rank := _rank_of(str(id))
		if rank > 1:
			parts.append("%s:%d" % [str(id), rank])
	for skill_id in ["ex", "ls", "fz", "en"]:
		var owned := str(skill_id)
		if upgrades.has(owned):
			parts.append("%s:%d" % [owned, _rank_of(owned)])
	return ",".join(parts)


func _pack_upgrades() -> String:
	var packed := _pack_ranks()
	if not tester:
		return packed
	var marked := TESTER_TOKEN
	if packed != "":
		marked = packed + "," + TESTER_TOKEN
	if marked.length() > 320:
		return packed
	return marked


# Squad favourites share the upgrades snapshot as fv:id.id. Omit them if they would pass 320 characters.
func _cloud_upgrades() -> String:
	var packed := _pack_upgrades()
	var token := "fv:" + _pack_favourites()
	var joined := token
	if packed != "":
		joined = packed + "," + token
	if joined.length() > 320:
		return packed
	return joined


func _cloud_favourite_payload(raw: String) -> Dictionary:
	var found := false
	var text := ""
	var pieces: PackedStringArray = raw.split(",", false)
	for piece in pieces:
		var bit: String = str(piece).strip_edges()
		if bit.begins_with("fv:"):
			found = true
			text = bit.substr(3)
	return {"found": found, "text": text}


func _tester_marked(raw: String) -> bool:
	for piece in raw.split(",", false):
		if str(piece).strip_edges() == TESTER_TOKEN:
			return true
	return false


func _unpack_ranks(raw: String) -> Dictionary:
	var out: Dictionary = {}
	var known: Array = ["hero", "sword", "archer", "shield", "saber", "lancer", "berserker", "horse", "suicide", "assassin", "heal", "level", "gate", "income", "ex", "ls", "fz", "en"]
	for piece in raw.split(",", false):
		var bits: PackedStringArray = piece.split(":")
		if bits.size() != 2:
			continue
		var id := str(bits[0])
		if not known.has(id):
			continue
		out[id] = clampi(int(bits[1]), 1, 20)
	return out


func _trim_ranks() -> void:
	var allowed: Array = _rank_ids()
	for skill_id in ["ex", "ls", "fz", "en"]:
		allowed.append(str(skill_id))
	var keep: Dictionary = {}
	for key in upgrades.keys():
		var id := str(key)
		if allowed.has(id):
			keep[id] = clampi(int(upgrades[key]), 1, 20)
	upgrades = keep


func _rank_dictionary() -> Dictionary:
	var out: Dictionary = {}
	for id in _rank_ids():
		var rank := _rank_of(str(id))
		if rank > 1:
			out[str(id)] = rank
	for skill_id in ["ex", "ls", "fz", "en"]:
		var owned := str(skill_id)
		if upgrades.has(owned):
			out[owned] = _rank_of(owned)
	return out


func _upgrade_ids() -> Array:
	var ids: Array = _rank_ids()
	for skill_id in ["ex", "ls", "fz", "en"]:
		var id := str(skill_id)
		if upgrades.has(id):
			ids.append(id)
	return ids


func _pending_mark() -> int:
	var step := 10
	var top := mini(cleared, 70)
	while step <= top:
		if not skill_marks.has(step):
			return step
		step += 10
	return 0


func _pack_marks() -> String:
	var parts: PackedStringArray = PackedStringArray()
	var step := 10
	while step <= 70:
		if skill_marks.has(step):
			parts.append(str(step))
		step += 10
	return ",".join(parts)


func _unpack_marks(raw: String) -> void:
	skill_marks = {}
	for piece in raw.split(",", false):
		var text := str(piece).strip_edges()
		if not text.is_valid_int():
			continue
		var mark := int(text)
		if mark >= 10 and mark <= 70 and mark % 10 == 0:
			skill_marks[mark] = true


func _skill_choices() -> Array:
	var open: Array = []
	for skill_id in ["ex", "ls", "fz", "en"]:
		var id := str(skill_id)
		if not upgrades.has(id):
			open.append(id)
	return open


func _offer_skill(after: Callable) -> bool:
	if _harness() or skill_due <= 0 or _skill_choices().is_empty():
		skill_due = 0
		return false
	skill_follow = after
	_show_skill_pick()
	return true


func _show_skill_pick() -> void:
	Engine.time_scale = 1.0
	_drop_battle()
	screen = "skill"
	var mark := skill_due
	var box := _open_page("Choose a skill")
	var lead := UiSkin.label("Level %d. Pick one new skill. It starts at rank 1. Coins in the shop raise it later." % mark, 16, Color("6b3a32"))
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lead.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(lead)
	for skill_id in _skill_choices():
		var id := str(skill_id)
		var label := "%s\n%s" % [Tr.t(BattleScript.skill_name(id)), Tr.t("rank %d" % 1)]
		var button := _menu_button(label, Color("f6c445"), _claim_skill.bind(id), 420, 18)
		button.set_meta("skill_id", id)
		button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(button)


func _claim_skill(id: String) -> void:
	if not BattleScript.is_skill(id) or skill_due <= 0 or upgrades.has(id):
		return
	var mark := skill_due
	upgrades[id] = 1
	skill_marks[mark] = true
	skill_due = 0
	_save_progress()
	var follow := skill_follow
	skill_follow = Callable()
	_show_skill_reward(id, follow)


func _show_skill_reward(id: String, follow: Callable) -> void:
	var reward = SkillReward.new()
	reward.skill_id = id
	reward.skill_title = BattleScript.skill_name(id)
	reward.finished.connect(_continue_skill.bind(follow), CONNECT_ONE_SHOT)
	add_child(reward)


func _continue_skill(follow: Callable) -> void:
	if follow.is_valid():
		follow.call()
	elif screen == "skill":
		_show_menu()


func open_result_upgrade() -> void:
	upgrade_from_result = true
	var battle := _battle_node()
	if battle != null and battle.has_method("set_result_hidden"):
		battle.call("set_result_hidden", true)
	_show_upgrade()


func _return_to_result() -> void:
	upgrade_from_result = false
	_disarm_upgrade_reset()
	var battle := _battle_node()
	screen = "battle"
	_clear_screens()
	if battle != null and is_instance_valid(battle) and battle.has_method("set_result_hidden"):
		battle.call("set_result_hidden", false)
		return
	_show_menu()


func _show_upgrade() -> void:
	screen = "upgrade"
	var box := _open_page("Upgrade")
	var purse := UiSkin.label("Coins  %d" % coins, 22, Color("1c140e"))
	purse.name = "UpgradeCoins"
	purse.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	purse.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(purse)
	var lead := UiSkin.label("Each fighter rank adds 5% blood and damage. Castle blood rises by 200 a time. Value rises by 0.1 each second. Rank 20 is the last. Skills you own rank the same way. Each rank row pays the coins below.", 15, Color("6b3a32"))
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lead.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(lead)
	var scroll := _vscroll()
	box.add_child(scroll)
	var list := VBoxContainer.new()
	list.name = "UpgradeList"
	list.add_theme_constant_override("separation", 8)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(list)
	for id in _upgrade_ids():
		list.add_child(_upgrade_row(str(id)))
	list.add_child(_make_reset_row())
	scroll.get_v_scroll_bar().value_changed.connect(_on_upgrade_scrolled)
	var back_to := Callable(self, "_return_to_result" if upgrade_from_result else "_show_menu")
	var back := _menu_button("Back", Color("e6c36a"), back_to)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _upgrade_who(id: String) -> String:
	if id == "gate":
		return "Castle blood"
	if id == "income":
		return "Value each second"
	if id == "hero":
		return "Hero"
	if BattleScript.is_skill(id):
		return BattleScript.skill_name(id)
	var entry: Dictionary = Catalog.find_in(roster, id)
	return str(entry.get("name", id))


func _rank_heading(who: String, id: String, rank: int) -> String:
	if id == "gate":
		return "%s    %d blood    rank %d of 20" % [who, BattleScript.castle_blood(rank), rank]
	if id == "income":
		return "%s    %s    rank %d of 20" % [who, BattleScript.income_line(BattleScript.income_rate(rank)), rank]
	return "%s    rank %d of 20" % [who, rank]


func _upgrade_row(id: String) -> HBoxContainer:
	var who := _upgrade_who(id)
	var row := HBoxContainer.new()
	row.set_meta("rank_id", id)
	row.set_meta("rank_who", who)
	row.add_theme_constant_override("separation", 12)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	var words := VBoxContainer.new()
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	words.add_theme_constant_override("separation", 0)
	var title := UiSkin.label("", 16, Color("1c140e"))
	title.name = "RankTitle"
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(title)
	var price := UiSkin.label("", 15, Color("8d2f28"))
	price.name = "RankPrice"
	price.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(price)
	row.add_child(words)
	var button := _menu_button("Rank up", Color("f6c445"), _buy_rank.bind(id), 168, 16)
	button.name = "RankPay"
	button.custom_minimum_size = Vector2(168, 48)
	row.add_child(button)
	_paint_upgrade_row(row)
	return row


func _paint_upgrade_row(row: HBoxContainer) -> void:
	var id := str(row.get_meta("rank_id", ""))
	var who := str(row.get_meta("rank_who", id))
	var rank := _rank_of(id)
	var title := row.find_child("RankTitle", true, false) as Label
	var price := row.find_child("RankPrice", true, false) as Label
	var button := row.find_child("RankPay", true, false) as Button
	if title != null:
		title.text = Tr.t(_rank_heading(who, id, rank))
	var cost := 0
	var pay := "Rank 20. Nothing left to pay."
	if rank < 20:
		cost = _rank_cost(rank)
		pay = "Rank %d costs %d coins" % [rank + 1, cost]
	if price != null:
		price.text = Tr.t(pay)
	if button == null:
		return
	button.disabled = rank >= 20 or coins < cost
	button.text = Tr.t("Full") if rank >= 20 else Tr.t("%d coins" % cost)
	if button.disabled:
		_solid_disabled(button, Color("a9b8c9"), Color("3e4a57"))
	else:
		UiSkin.apply(button, Color("f6c445"), 16, Color("5c3b12"))


func _paint_upgrade_page() -> bool:
	var purse := find_child("UpgradeCoins", true, false) as Label
	var list := find_child("UpgradeList", true, false) as VBoxContainer
	if purse == null or list == null or list.get_node_or_null("UpgradeReset") == null:
		return false
	purse.text = Tr.t("Coins  %d" % coins)
	for child in list.get_children():
		if child is HBoxContainer and str(child.name) != "UpgradeReset":
			_paint_upgrade_row(child)
	var reset_row := list.get_node_or_null("UpgradeReset") as VBoxContainer
	if reset_row == null:
		return false
	_paint_reset_row(reset_row)
	return true


func _keep_upgrade_place() -> void:
	var scroller := _find_scroll(self)
	var kept := 0
	if scroller != null:
		kept = scroller.scroll_vertical
	var list := find_child("UpgradeList", true, false) as VBoxContainer
	var rows := _upgrade_ids().size() + 1
	if list != null and list.get_node_or_null("UpgradeReset") != null and list.get_child_count() == rows and _paint_upgrade_page():
		return
	_show_upgrade()
	var fresh := _find_scroll(self)
	if fresh == null or kept <= 0:
		return
	fresh.scroll_vertical = kept
	get_tree().process_frame.connect(func() -> void:
		if is_instance_valid(fresh):
			fresh.scroll_vertical = kept
	, CONNECT_ONE_SHOT)


func _buy_rank(id: String) -> void:
	if not _upgrade_ids().has(id):
		return
	var rank := _rank_of(id)
	if rank >= 20:
		return
	var cost := _rank_cost(rank)
	if coins < cost:
		return
	coins -= cost
	upgrades[id] = rank + 1
	_save_progress()
	_keep_upgrade_place()



func _make_reset_row() -> VBoxContainer:
	var stack := VBoxContainer.new()
	stack.name = "UpgradeReset"
	stack.set_meta("reset_armed", false)
	stack.set_meta("reset_kind", "idle")
	stack.set_meta("reset_back", 0)
	stack.set_meta("reset_scroll", -1)
	stack.set_meta("reset_latch_wait", 0)
	stack.add_theme_constant_override("separation", 8)
	stack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stack.z_index = 2
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var words := VBoxContainer.new()
	words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	words.add_theme_constant_override("separation", 0)
	var title := UiSkin.label("Reset upgrades", 16, Color("1c140e"))
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(title)
	var note := UiSkin.label("", 15, Color("8d2f28"))
	note.name = "ResetNote"
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	words.add_child(note)
	row.add_child(words)
	var button := ResetPayButton.new()
	button.name = "ResetPay"
	button.text = Tr.t(RESET_LABEL)
	button.set_meta("en", RESET_LABEL)
	var color := Color("c44536")
	UiSkin.apply(button, color, 16, Color("f3e6c8"))
	var font := Tr.font()
	var wide := 280.0
	if font != null:
		var text_size: Vector2 = font.get_string_size(button.text, HORIZONTAL_ALIGNMENT_LEFT, -1, 16)
		wide = maxf(280.0, text_size.x + 40.0)
	button.custom_minimum_size = Vector2(wide, 52)
	button.size_flags_horizontal = Control.SIZE_SHRINK_END
	button.pressed.connect(func() -> void:
		Sfx.play("click", 1.0, -6.0)
		_press_upgrade_reset()
	)
	row.add_child(button)
	stack.add_child(row)
	var confirm := ResetPayButton.new()
	confirm.name = "ResetConfirm"
	confirm.visible = false
	confirm.z_index = 8
	confirm.mouse_filter = Control.MOUSE_FILTER_STOP
	confirm.alignment = HORIZONTAL_ALIGNMENT_CENTER
	confirm.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	confirm.clip_text = false
	confirm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	confirm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	confirm.custom_minimum_size = Vector2(280, 88)
	UiSkin.apply(confirm, Color("1c140e"), 18, Color("f3e6c8"))
	confirm.pressed.connect(func() -> void:
		Sfx.play("click", 1.0, -6.0)
		_press_upgrade_confirm()
	)
	stack.add_child(confirm)
	_paint_reset_row(stack)
	return stack


func _reset_row() -> VBoxContainer:
	return _live_reset(self)


func _live_reset(node: Node) -> VBoxContainer:
	if node.is_queued_for_deletion():
		return null
	if node.name == "UpgradeReset" and node is VBoxContainer:
		return node as VBoxContainer
	var found: VBoxContainer = null
	for child in node.get_children():
		found = _live_reset(child)
		if found != null:
			return found
	return null


func _paint_reset_row(row: VBoxContainer) -> void:
	var note := row.find_child("ResetNote", true, false) as Label
	if note == null:
		return
	var confirm := row.find_child("ResetConfirm", true, false) as Button
	var armed := bool(row.get_meta("reset_armed", false))
	if not armed:
		if confirm != null:
			confirm.visible = false
		var kind: String = str(row.get_meta("reset_kind", "idle"))
		if kind == "poor":
			note.text = Tr.t("You need 500 diamonds.")
			return
		if kind == "done":
			var back: int = int(row.get_meta("reset_back", 0))
			note.text = Tr.t("%d coins came back." % back)
			return
		note.text = Tr.t("Returns the coins spent on ranks and sets every rank to 1.")
		return
	var back_coins: int = _upgrade_refund()
	note.text = Tr.t("This will return %d coins and set every rank to 1." % back_coins)
	if confirm == null:
		return
	confirm.text = Tr.t("Confirm reset · 500 diamonds\n%d coins come back. Every rank returns to 1." % back_coins)
	confirm.visible = true


func _on_upgrade_scrolled(_value: float) -> void:
	if upgrade_reset_hold > 0 or screen != "upgrade":
		return
	var row := _reset_row()
	if row == null or not bool(row.get_meta("reset_armed", false)):
		return
	var armed_at: int = int(row.get_meta("reset_scroll", -1))
	if armed_at < 0:
		return
	var scroller := _find_scroll(self)
	if scroller == null or scroller.scroll_vertical == armed_at:
		return
	_disarm_upgrade_reset()


func _latch_reset_scroll() -> void:
	var row := _reset_row()
	if row == null or not bool(row.get_meta("reset_armed", false)):
		return
	var confirm := row.find_child("ResetConfirm", true, false) as Button
	var waits: int = int(row.get_meta("reset_latch_wait", 0))
	if confirm != null and confirm.visible and confirm.size.y < 20.0 and waits < 3:
		row.set_meta("reset_latch_wait", waits + 1)
		var tree := get_tree()
		if tree != null and not tree.process_frame.is_connected(_latch_reset_scroll):
			tree.process_frame.connect(_latch_reset_scroll, CONNECT_ONE_SHOT)
		return
	_reveal_reset_confirm(row)
	var scroller := _find_scroll(self)
	var at := 0
	if scroller != null:
		at = scroller.scroll_vertical
	row.set_meta("reset_scroll", at)


func _reveal_reset_confirm(row: VBoxContainer) -> void:
	var confirm := row.find_child("ResetConfirm", true, false) as Button
	if confirm == null or not confirm.visible or confirm.size.y < 20.0:
		return
	var scroller := _find_scroll(self)
	if scroller == null:
		return
	var overflow := confirm.get_global_rect().end.y - (scroller.get_global_rect().end.y - 8.0)
	if overflow <= 1.0:
		return
	var next := scroller.scroll_vertical + int(ceil(overflow))
	if next < 0:
		next = 0
	scroller.scroll_vertical = next


func _arm_upgrade_reset(row: VBoxContainer) -> void:
	row.set_meta("reset_scroll", -1)
	row.set_meta("reset_latch_wait", 0)
	_mark_reset(row, true, "armed", 0)
	var tree := get_tree()
	if tree == null:
		return
	if tree.process_frame.is_connected(_latch_reset_scroll):
		return
	tree.process_frame.connect(_latch_reset_scroll, CONNECT_ONE_SHOT)


func _mark_reset(row: VBoxContainer, armed_now: bool, kind_now: String, back_now: int) -> void:
	upgrade_reset_hold += 1
	row.set_meta("reset_armed", armed_now)
	row.set_meta("reset_kind", kind_now)
	row.set_meta("reset_back", back_now)
	_paint_reset_row(row)
	upgrade_reset_hold -= 1
	if upgrade_reset_hold < 0:
		upgrade_reset_hold = 0


func _disarm_upgrade_reset() -> void:
	if upgrade_reset_hold > 0:
		return
	var row := _reset_row()
	if row == null or not bool(row.get_meta("reset_armed", false)):
		return
	row.set_meta("reset_scroll", -1)
	_mark_reset(row, false, "idle", 0)


func _press_upgrade_reset() -> void:
	var row := _reset_row()
	if row == null:
		return
	if diamonds < RESET_DIAMONDS:
		_mark_reset(row, false, "poor", 0)
		return
	if bool(row.get_meta("reset_armed", false)):
		return
	_arm_upgrade_reset(row)


func _press_upgrade_confirm() -> void:
	var row := _reset_row()
	if row == null or not bool(row.get_meta("reset_armed", false)):
		return
	if diamonds < RESET_DIAMONDS:
		_mark_reset(row, false, "poor", 0)
		return
	_commit_upgrade_reset(row)


func _commit_upgrade_reset(row: VBoxContainer) -> void:
	if diamonds < RESET_DIAMONDS:
		_mark_reset(row, false, "poor", 0)
		return
	var refund := _upgrade_refund()
	diamonds -= RESET_DIAMONDS
	var room := 20000000 - coins
	if room < 0:
		room = 0
	var back := refund
	if back > room:
		back = room
	coins += back
	_clear_upgrade_ranks()
	_mark_reset(row, false, "done", back)
	_save_progress()
	_keep_upgrade_place()


func _clear_upgrade_ranks() -> void:
	var kept: Dictionary = {}
	for skill_id in ["ex", "ls", "fz", "en"]:
		var owned_id := str(skill_id)
		if upgrades.has(owned_id):
			kept[owned_id] = 1
	upgrades = kept


func _duel_terms_line() -> String:
	if not terms_known and Net.role == "guest":
		return "The host chooses your ranks or maximum. You can leave."
	if duel_mode == "max":
		return "Maximum. Both sides fight at rank 20. You can leave."
	return "Your ranks. Each side uses the ranks saved on that account. You can leave."


func _set_duel_choice(mode: String) -> void:
	duel_choice = "max" if mode == "max" else "own"
	_show_duel()


func _load_progress() -> void:
	unlocked = 1
	cleared = 0
	intros = {}
	duel_celebrated = false
	duel_celebrate = false
	diamonds = 0
	coins = 0
	level_pay = {}
	auto_left = AUTO_STOCK
	auto_at = 0.0
	upgrades = {}
	skill_marks = {}
	favourites = []
	saber_skin = false
	saber_worn = "none"
	sheet_owned = {}
	sheet_worn = {}
	_blank_armory()
	diamond_paid = 1
	code_paid = false
	tester = false
	var migrated := false
	var duel_mark: bool = false
	var packed_token := ""
	var cfg: ConfigFile = ConfigFile.new()
	if cfg.load(SAVE_PATH) == OK:
		unlocked = clampi(int(cfg.get_value("progress", "unlocked", 1)), 1, Levels.count())
		var stored := int(cfg.get_value("progress", "cleared", -1))
		if stored < 0:
			cleared = maxi(0, unlocked - 1)
		else:
			cleared = clampi(stored, 0, Levels.count())
		diamonds = maxi(0, int(cfg.get_value("progress", "diamonds", 0)))
		coins = maxi(0, int(cfg.get_value("progress", "coins", 0)))
		level_pay = _unpack_pay(str(cfg.get_value("progress", "level_pay", "")))
		if cfg.has_section_key("progress", "auto_left"):
			auto_left = clampi(int(cfg.get_value("progress", "auto_left", AUTO_STOCK)), 0, AUTO_STOCK)
			auto_at = float(cfg.get_value("progress", "auto_at", 0.0))
		var stored_ranks := str(cfg.get_value("progress", "upgrades", ""))
		upgrades = _unpack_ranks(stored_ranks)
		_unpack_marks(str(cfg.get_value("progress", "skill_marks", "")))
		saber_skin = bool(cfg.get_value("progress", "saber_skin", false))
		if cfg.has_section_key("progress", "saber_worn"):
			saber_worn = str(cfg.get_value("progress", "saber_worn", "none"))
		else:
			saber_worn = "navy" if saber_skin else "none"
		if cfg.has_section_key("progress", "diamond_paid"):
			diamond_paid = clampi(int(cfg.get_value("progress", "diamond_paid", 1)), 1, Levels.count())
		else:
			diamond_paid = 1
		code_paid = bool(cfg.get_value("progress", "code_paid", false))
		tester = bool(cfg.get_value("progress", "tester", false)) or _tester_marked(stored_ranks)
		navy_settled = bool(cfg.get_value("progress", "navy_settled", false))
		sheet_owned = _unpack_keys(str(cfg.get_value("progress", "sheet_owned", "")))
		sheet_worn = _unpack_keys(str(cfg.get_value("progress", "sheet_worn", "")))
		_apply_armory_pack(
			str(cfg.get_value("progress", "weapons", "")),
			str(cfg.get_value("progress", "worn", "")),
			str(cfg.get_value("progress", "absorber", "")),
			int(cfg.get_value("progress", "legend", 0)),
			str(cfg.get_value("progress", "pity", "")),
			str(cfg.get_value("progress", "roads", "")),
			str(cfg.get_value("progress", "last_pull", ""))
		)
		if _lift_armory_ledger():
			migrated = true
		rank_cleared = clampi(int(cfg.get_value("progress", "rank_cleared", 0)), 0, Levels.count())
		rank_time = float(cfg.get_value("progress", "rank_time", 0.0))
		game_name = _clean_name(str(cfg.get_value("progress", "game_name", "")))
		favorite = str(cfg.get_value("progress", "favorite", ""))
		favorite_skin = str(cfg.get_value("progress", "favorite_skin", ""))
		_read_favourites(str(cfg.get_value("progress", "favourites", "")))
		best_rank = clampi(int(cfg.get_value("progress", "best_rank", 0)), 0, 100000)
		var stored_story: int = int(cfg.get_value("progress", "story_version", 0))
		story_version = stored_story
		story_seen = _unpack_seen(str(cfg.get_value("progress", "story_seen", "")))
		invasion_waves = str(cfg.get_value("progress", "invasion_waves", ""))
		invasion_gems = str(cfg.get_value("progress", "invasion_gems", ""))
		invasion_skills = str(cfg.get_value("progress", "invasion_skills", ""))
		invasion_score = _bound_invasion(int(cfg.get_value("progress", "invasion_score", 1000)))
		invasion_played = bool(cfg.get_value("progress", "invasion_played", false))
		var lang_code := str(cfg.get_value("progress", "lang", "en"))
		if lang_code == "zh_cn":
			saved_lang = "zh_cn"
		elif lang_code == "zh":
			saved_lang = "zh"
		else:
			saved_lang = "en"
		intros = _unpack_intros(str(cfg.get_value("progress", "intros", "")))
		for key in story_seen.keys():
			var seen_id := str(key)
			if seen_id.begins_with("nv:"):
				packed_token = seen_id
				break
		if stored_story < Story.CAMPAIGN:
			unlocked = 1
			cleared = 0
			rank_cleared = 0
			rank_time = 0.0
			level_pay = {}
			auto_left = AUTO_STOCK
			auto_at = 0.0
		if stored_story < Story.VERSION:
			story_seen = {}
			story_version = Story.VERSION
			migrated = true
		if cfg.has_section_key("progress", "duel_celebrated"):
			duel_celebrated = bool(cfg.get_value("progress", "duel_celebrated", false))
		else:
			duel_celebrated = Story.duel_open(cleared)
			duel_mark = duel_celebrated
		if _duel_is_open() and not duel_celebrated:
			duel_celebrate = true
	_normalize_progress()
	_adopt_early(cfg, packed_token)
	_refresh_auto()
	var paid := _take_road_pay()
	_apply_skins()
	if paid or _navy_dirty or migrated or duel_mark or (early_fresh and not _harness()):
		_save_progress()
	if not _harness():
		Tr.set_lang(saved_lang)
		_apply_lang_font()


func _normalize_progress() -> void:
	unlocked = clampi(unlocked, 1, Levels.count())
	cleared = clampi(cleared, 0, Levels.count())
	diamonds = clampi(diamonds, 0, 200000000)
	diamond_paid = clampi(diamond_paid, 1, Levels.count())
	if not _navy_checked:
		_navy_was_settled = navy_settled
		_navy_checked = true
	var own_saber_sheet := bool(sheet_owned.get("saber", false))
	var paid_navy := saber_skin
	if paid_navy or saber_worn == "navy":
		if paid_navy and not own_saber_sheet and not _navy_was_settled and _navy_grant_amount == 0:
			var before := diamonds
			diamonds = mini(200000000, diamonds + SKIN_COST)
			_navy_grant_amount = diamonds - before
		if paid_navy:
			_navy_local_paid = true
		saber_skin = false
		saber_worn = "none"
		navy_settled = true
		_navy_dirty = true
	elif saber_worn != "none":
		saber_worn = "none"
	var keep: Dictionary = {}
	for key in sheet_worn.keys():
		var id := str(key)
		if bool(sheet_owned.get(id, false)):
			keep[id] = true
	sheet_worn = keep
	saber_worn = "none"
	if favorite != "" and not Story.known_ids(cleared).has(favorite):
		favorite = ""
		favorite_skin = ""
	coins = clampi(coins, 0, 20000000)
	auto_left = clampi(auto_left, 0, AUTO_STOCK)
	_trim_ranks()
	_trim_favourites()


func _save_progress() -> void:
	_drop_nv()
	var cfg: ConfigFile = ConfigFile.new()
	cfg.set_value("progress", "unlocked", unlocked)
	cfg.set_value("progress", "cleared", cleared)
	cfg.set_value("progress", "diamonds", diamonds)
	cfg.set_value("progress", "coins", coins)
	cfg.set_value("progress", "level_pay", _pack_pay())
	cfg.set_value("progress", "auto_left", auto_left)
	cfg.set_value("progress", "auto_at", auto_at)
	cfg.set_value("progress", "upgrades", _pack_upgrades())
	cfg.set_value("progress", "skill_marks", _pack_marks())
	cfg.set_value("progress", "saber_skin", saber_skin)
	cfg.set_value("progress", "saber_worn", saber_worn)
	cfg.set_value("progress", "sheet_owned", _pack_keys(sheet_owned))
	cfg.set_value("progress", "sheet_worn", _pack_keys(sheet_worn))
	cfg.set_value("progress", "diamond_paid", diamond_paid)
	cfg.set_value("progress", "code_paid", code_paid)
	cfg.set_value("progress", "tester", tester)
	cfg.set_value("progress", "navy_settled", navy_settled)
	cfg.set_value("progress", "rank_cleared", rank_cleared)
	cfg.set_value("progress", "rank_time", rank_time)
	cfg.set_value("progress", "game_name", game_name)
	cfg.set_value("progress", "favorite", favorite)
	cfg.set_value("progress", "favorite_skin", favorite_skin)
	cfg.set_value("progress", "favourites", _pack_favourites())
	cfg.set_value("progress", "best_rank", best_rank)
	cfg.set_value("progress", "story_version", story_version)
	cfg.set_value("progress", "story_seen", _pack_seen(story_seen))
	cfg.set_value("progress", "invasion_waves", invasion_waves)
	cfg.set_value("progress", "invasion_gems", invasion_gems)
	cfg.set_value("progress", "invasion_skills", invasion_skills)
	cfg.set_value("progress", "invasion_score", invasion_score)
	cfg.set_value("progress", "invasion_played", invasion_played)
	var lang_out := saved_lang
	if not _harness():
		lang_out = Tr.lang
	cfg.set_value("progress", "lang", lang_out)
	if not _harness():
		Early.ensure()
	if Early.unlocks.has("walker"):
		var early_token := Early.token()
		if early_token != "":
			cfg.set_value("progress", "early", early_token)
	cfg.set_value("progress", "intros", _pack_intros())
	_ensure_armory()
	cfg.set_value("progress", "weapons", Armory.pack_weapons(weapons))
	cfg.set_value("progress", "worn", Armory.pack_worn(worn_slots))
	cfg.set_value("progress", "absorber", _pack_absorber())
	cfg.set_value("progress", "legend", legend_bank)
	cfg.set_value("progress", "pity", Armory.pack_pity(pity_a, pity_s))
	cfg.set_value("progress", "roads", Armory.pack_roads(road_paid))
	cfg.set_value("progress", "last_pull", last_pull)
	cfg.set_value("progress", "duel_celebrated", duel_celebrated)
	cfg.save(SAVE_PATH)
	_store_armory_ledger()
	Cloud.push(_snapshot())
	_push_profile()


func _snapshot() -> Dictionary:
	return {
		"unlocked": unlocked,
		"cleared": cleared,
		"diamonds": diamonds,
		"coins": coins,
		"upgrades": _cloud_upgrades(),
		"saber_skin": saber_skin,
		"saber_worn": saber_worn,
		"sheet_owned": _pack_keys(sheet_owned),
		"sheet_worn": _pack_keys(sheet_worn),
		"diamond_paid": diamond_paid,
		"code_paid": code_paid,
		"story_version": story_version,
		"story_seen": _cloud_seen(),
		"skill_marks": _pack_marks(),
		"level_pay": _pack_pay(),
		"intros": _pack_intros(),
		"weapons": Armory.pack_weapons(weapons),
		"worn": Armory.pack_worn(worn_slots),
		"absorber": _pack_absorber(),
		"legend": legend_bank,
		"pity": Armory.pack_pity(pity_a, pity_s),
		"roads": Armory.pack_roads(road_paid),
		"last_pull": last_pull,
		"duel_celebrated": duel_celebrated,
		"invasion_waves": invasion_waves,
		"invasion_gems": invasion_gems,
		"invasion_skills": invasion_skills,
		"auto_left": auto_left,
		"auto_at": int(floor(maxf(0.0, auto_at))),
		"early": Early.token(),
	}


func _wants_account_row() -> bool:
	if layout_account:
		return true
	return OS.has_feature("web") and Cloud.configured()


func _account_line() -> String:
	if Cloud.last_error != "":
		return Cloud.last_error
	if Cloud.signed_in:
		var who := game_name
		if who == "":
			who = Cloud.display_name
		if who == "":
			who = Cloud.email
		if who == "":
			who = "Google"
		return Tr.t("Progress follows this Google account · ") + who
	return "Sign in with Google. Progress follows that account."


func _on_account_button() -> void:
	if Cloud.signed_in:
		Cloud.sign_out()
	else:
		_switch_account()


func _switch_account() -> void:
	if not _wants_account_row() or not Cloud.configured():
		return
	if Cloud.signed_in and applied_uid == Cloud.uid() and not Cloud.hold_push:
		Cloud.push(_snapshot())
		_push_profile()
	switch_open = true
	switch_from_uid = Cloud.uid()
	held_profile = {}
	Cloud.sign_in(Cloud.signed_in)


func _bind_cloud() -> void:
	if Cloud.account_changed.is_connected(_on_account):
		return
	Cloud.account_changed.connect(_on_account)
	Cloud.save_arrived.connect(_on_cloud_save)
	Cloud.profile_arrived.connect(_on_profile)
	Cloud.board_arrived.connect(_on_board)
	Cloud.invasions_arrived.connect(_on_invasions)


func _on_account() -> void:
	var signed_out := was_cloud_signed and not Cloud.signed_in
	was_cloud_signed = Cloud.signed_in
	if signed_out:
		switch_open = false
		profile_own = false
		rank_wait = false
		_restore_guest()
		_show_start()
		return
	var uid := Cloud.uid()
	if uid != "" and uid != applied_uid and (switch_open or applied_uid != ""):
		held_profile = {}
		profile_own = false
		rank_wait = false
		_show_start()
		return
	if switch_open and uid == switch_from_uid:
		switch_open = false
	if screen == "start":
		_show_start()
		return
	if screen == "rank":
		if _board_problem() != "":
			rank_wait = false
			_paint_rank(false)
		elif not rank_wait:
			_paint_rank(false)
		return
	if screen == "menu" or screen == "name" or screen == "opening":
		_show_menu()


func _on_cloud_save(data: Dictionary) -> void:
	var uid := Cloud.uid()
	if uid == "":
		return
	var switching := switch_open
	if data.has("diamonds"):
		if applied_uid == uid:
			return
		_replace_from_cloud(data)
		_refresh_after_account(switching)
		return
	if applied_uid == "":
		applied_uid = uid
		switch_open = false
		_save_progress()
		_refresh_after_account(switching)
		return
	_replace_from_cloud(data)
	_refresh_after_account(switching)


func _refresh_after_account(switching: bool) -> void:
	if switching or screen == "start":
		_show_start()
	elif screen == "menu" or screen == "name" or screen == "opening":
		_show_menu()


func _flag(value: Variant) -> bool:
	if value is bool:
		return value
	if value is int or value is float:
		return int(value) != 0
	var text := str(value).strip_edges().to_lower()
	return text == "true" or text == "1"


func _whole(value: Variant, fallback: int) -> int:
	if value is int:
		return value
	if value is float:
		return int(value)
	if str(value).is_valid_int():
		return int(str(value))
	return fallback


func _remember_guest() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	cfg.save(GUEST_PATH)


func _reset_progress_fields() -> void:
	unlocked = 1
	cleared = 0
	intros = {}
	duel_celebrated = false
	duel_celebrate = false
	diamonds = 0
	coins = 0
	level_pay = {}
	auto_left = AUTO_STOCK
	auto_at = 0.0
	upgrades = {}
	skill_marks = {}
	favourites = []
	saber_skin = false
	saber_worn = "none"
	sheet_owned = {}
	sheet_worn = {}
	_blank_armory()
	diamond_paid = 1
	code_paid = false
	tester = false
	navy_settled = true
	rank_cleared = 0
	rank_time = 0.0
	game_name = ""
	favorite = ""
	favorite_skin = ""
	best_rank = 0
	story_version = Story.VERSION
	story_seen = {}
	invasion_waves = ""
	invasion_gems = ""
	invasion_skills = ""
	invasion_score = 1000
	invasion_played = false


func _restore_guest() -> void:
	applied_uid = ""
	held_profile = {}
	switch_open = false
	var lang := saved_lang
	_reset_progress_fields()
	saved_lang = lang
	Early.roll()
	early_fresh = true
	_normalize_progress()
	_apply_skins()
	_refresh_auto()
	_save_progress()


func _replace_from_cloud(data: Dictionary) -> void:
	var keep_armory := applied_uid == ""
	var kept_weapons: Dictionary = weapons.duplicate(true)
	var kept_worn: Array = worn_slots.duplicate(true)
	var kept_abs_level := absorber_level
	var kept_abs_bank := absorber_bank
	var kept_legend := legend_bank
	var kept_pity_a: Dictionary = pity_a.duplicate(true)
	var kept_pity_s: Dictionary = pity_s.duplicate(true)
	var kept_roads: Dictionary = road_paid.duplicate(true)
	var kept_pull := last_pull
	var lang := saved_lang
	_reset_progress_fields()
	saved_lang = lang
	if data.has("diamonds"):
		var cloud_version := _whole(data.get("story_version", 0), 0)
		if cloud_version >= Story.CAMPAIGN:
			unlocked = clampi(_whole(data.get("unlocked", 1), 1), 1, Levels.count())
			cleared = clampi(_whole(data.get("cleared", 0), 0), 0, Levels.count())
		diamonds = clampi(_whole(data.get("diamonds", 0), 0), 0, 200000000)
		coins = clampi(_whole(data.get("coins", 0), 0), 0, 20000000)
		diamond_paid = clampi(_whole(data.get("diamond_paid", 1), 1), 1, Levels.count())
		code_paid = _flag(data.get("code_paid", false))
		var upgrade_text := str(data.get("upgrades", ""))
		upgrades = _unpack_ranks(upgrade_text)
		tester = _tester_marked(upgrade_text)
		var fav_pack: Dictionary = _cloud_favourite_payload(upgrade_text)
		if bool(fav_pack.get("found", false)):
			_read_favourites(str(fav_pack.get("text", "")))
		sheet_owned = _unpack_keys(str(data.get("sheet_owned", "")))
		sheet_worn = _unpack_keys(str(data.get("sheet_worn", "")))
		_apply_armory_pack(
			str(data.get("weapons", "")),
			str(data.get("worn", "")),
			str(data.get("absorber", "")),
			_whole(data.get("legend", 0), 0),
			str(data.get("pity", "")),
			str(data.get("roads", "")),
			str(data.get("last_pull", ""))
		)
		if keep_armory:
			weapons = Armory.merge_weapons(kept_weapons, str(data.get("weapons", "")))
			worn_slots = Armory.merge_worn(kept_worn, str(data.get("worn", "")), weapons)
			absorber_level = maxi(absorber_level, kept_abs_level)
			absorber_bank = maxi(absorber_bank, kept_abs_bank)
			legend_bank = maxi(legend_bank, kept_legend)
			var kept_pity: Dictionary = Armory.merge_pity(pity_a, pity_s, Armory.pack_pity(kept_pity_a, kept_pity_s))
			pity_a = kept_pity["a"]
			pity_s = kept_pity["s"]
			road_paid = Armory.merge_roads(kept_roads, Armory.pack_roads(road_paid))
			if last_pull == "" and kept_pull != "":
				last_pull = kept_pull
		if cloud_version >= Story.VERSION:
			var cloud_seen: Dictionary = _unpack_seen(str(data.get("story_seen", "")))
			for key in cloud_seen.keys():
				var seen_id := str(key)
				if not seen_id.begins_with("nv:"):
					story_seen[seen_id] = true
		if data.has("skill_marks"):
			_unpack_marks(str(data.get("skill_marks", "")))
		if data.has("level_pay"):
			level_pay = _unpack_pay(str(data.get("level_pay", "")))
		if data.has("intros"):
			intros = _unpack_intros(str(data.get("intros", "")))
		if data.has("duel_celebrated"):
			duel_celebrated = _flag(data.get("duel_celebrated", false))
		else:
			duel_celebrated = Story.duel_open(cleared)
		if data.has("invasion_waves"):
			invasion_waves = str(data.get("invasion_waves", ""))
			invasion_gems = str(data.get("invasion_gems", ""))
			invasion_skills = str(data.get("invasion_skills", ""))
		if data.has("auto_left"):
			auto_left = clampi(_whole(data.get("auto_left", AUTO_STOCK), AUTO_STOCK), 0, AUTO_STOCK)
			var raw_at: Variant = data.get("auto_at", 0.0)
			auto_at = float(raw_at) if raw_at != null else 0.0
		rank_cleared = cleared
		rank_time = 0.0
	var early_text := ""
	if data.has("early"):
		early_text = str(data.get("early", ""))
	if early_text != "" and Early.apply_token(early_text):
		early_fresh = false
	else:
		Early.roll()
		early_fresh = true
	if _duel_is_open() and not duel_celebrated:
		duel_celebrate = true
	_normalize_progress()
	_refresh_auto()
	_apply_skins()
	applied_uid = Cloud.uid()
	switch_open = false
	if held_profile.is_empty():
		_save_progress()
	else:
		_apply_profile(held_profile)


func _merge_from_cloud(data: Dictionary) -> void:
	if data.is_empty() or not data.has("diamonds"):
		_save_progress()
		if screen == "start":
			_show_start()
		return
	var was_open := _duel_is_open()
	var cloud_version := _whole(data.get("story_version", 0), 0)
	if cloud_version >= Story.CAMPAIGN:
		unlocked = maxi(unlocked, clampi(_whole(data.get("unlocked", 1), 1), 1, Levels.count()))
		cleared = maxi(cleared, clampi(_whole(data.get("cleared", 0), 0), 0, Levels.count()))
	if cloud_version >= Story.VERSION:
		var cloud_seen: Dictionary = _unpack_seen(str(data.get("story_seen", "")))
		var cloud_token := ""
		for key in cloud_seen.keys():
			var seen_id := str(key)
			if seen_id.begins_with("nv:"):
				cloud_token = seen_id
			else:
				story_seen[seen_id] = true
		if cloud_token != "":
			Early.apply_token(cloud_token)
	diamond_paid = maxi(diamond_paid, clampi(_whole(data.get("diamond_paid", 1), 1), 1, Levels.count()))
	story_version = Story.VERSION
	var cloud_diamonds := clampi(_whole(data.get("diamonds", 0), 0), 0, 200000000)
	var base_diamonds := diamonds - _navy_grant_amount
	if base_diamonds < 0:
		base_diamonds = 0
	diamonds = maxi(base_diamonds, cloud_diamonds)
	coins = maxi(coins, clampi(_whole(data.get("coins", 0), 0), 0, 20000000))
	var upgrade_text := str(data.get("upgrades", ""))
	var cloud_ranks := _unpack_ranks(upgrade_text)
	for key in cloud_ranks.keys():
		var rank_id := str(key)
		upgrades[rank_id] = maxi(_rank_of(rank_id), int(cloud_ranks[rank_id]))
	if _tester_marked(upgrade_text):
		tester = true
	var fav_pack: Dictionary = _cloud_favourite_payload(upgrade_text)
	if bool(fav_pack.get("found", false)):
		_read_favourites(str(fav_pack.get("text", "")))
	code_paid = code_paid or _flag(data.get("code_paid", false))
	var cloud_owned := _unpack_keys(str(data.get("sheet_owned", "")))
	for key in cloud_owned.keys():
		sheet_owned[str(key)] = true
	if data.has("weapons") or data.has("worn") or data.has("absorber") or data.has("pity") or data.has("roads") or data.has("legend"):
		_merge_armory(data)
	var cloud_paid := _flag(data.get("saber_skin", false))
	var own_sheet := bool(sheet_owned.get("saber", false))
	if not _navy_was_settled and not own_sheet:
		if cloud_paid or (_navy_local_paid and cloud_diamonds <= base_diamonds):
			diamonds = mini(200000000, diamonds + SKIN_COST)
	if cloud_paid or _navy_local_paid or str(data.get("saber_worn", "none")) == "navy":
		navy_settled = true
		_navy_dirty = true
	saber_skin = false
	saber_worn = "none"
	_navy_was_settled = true
	_navy_grant_amount = 0
	var cloud_worn := _unpack_keys(str(data.get("sheet_worn", "")))
	if not cloud_worn.is_empty():
		sheet_worn = cloud_worn
	if data.has("skill_marks"):
		var kept_marks: Dictionary = skill_marks.duplicate()
		_unpack_marks(str(data.get("skill_marks", "")))
		for mark_key in kept_marks.keys():
			skill_marks[mark_key] = true
	if data.has("level_pay"):
		var cloud_pay: Dictionary = _unpack_pay(str(data.get("level_pay", "")))
		for pay_key in cloud_pay.keys():
			level_pay[pay_key] = maxi(int(level_pay.get(pay_key, 0)), int(cloud_pay[pay_key]))
	if data.has("intros"):
		var cloud_intros: Dictionary = _unpack_intros(str(data.get("intros", "")))
		for intro_key in cloud_intros.keys():
			intros[str(intro_key)] = true
	if data.has("duel_celebrated"):
		duel_celebrated = duel_celebrated or _flag(data.get("duel_celebrated", false))
	if data.has("invasion_waves") and invasion_waves == "" and invasion_gems == "" and invasion_skills == "":
		invasion_waves = str(data.get("invasion_waves", ""))
		invasion_gems = str(data.get("invasion_gems", ""))
		invasion_skills = str(data.get("invasion_skills", ""))
	if data.has("early"):
		var merged_early := str(data.get("early", ""))
		if merged_early != "":
			Early.apply_token(merged_early)
	if not was_open and _duel_is_open() and not duel_celebrated:
		duel_celebrate = true
	_normalize_progress()
	_take_road_pay()
	_apply_skins()
	_save_progress()
	if screen == "menu":
		_show_menu()
	elif screen == "start":
		_show_start()
	elif screen == "shop":
		_show_shop()
	elif screen == "skin" or screen == "characters":
		_show_characters()
	elif screen == "character":
		_show_character()
	elif screen == "upgrade":
		_keep_upgrade_place()
	elif screen == "weapon":
		_show_weapon()
	elif screen == "draw":
		_show_draw()


func _needs_name() -> bool:
	return OS.has_feature("web") and Cloud.signed_in and Cloud.profile_ready and game_name.length() < 2


func _show_opening() -> void:
	screen = "opening"
	var box := _open_page("Your account")
	var waiting := "Opening your account."
	if Cloud.last_error != "":
		waiting = Cloud.last_error
	var hint := UiSkin.label(waiting, 18, Color("1c140e"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(hint)
	var guest := _menu_button("Play as guest", Color("f3e6c8"), _play_guest, 420, 18)
	guest.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(guest)


func _play_guest() -> void:
	Cloud.sign_out()


func _show_name() -> void:
	screen = "name"
	var box := _open_page("Your name")
	var hint := UiSkin.label("Choose a name of 2 to 16 letters and numbers.", 16, Color("6b3a32"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(hint)
	var note := UiSkin.label("", 18, Color("1c140e"))
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(note)
	name_note = note
	if _web_touch():
		hint.text = Tr.t("Tap the white box, type 2 to 16 letters and numbers, then press Set name.")
		var gap := Control.new()
		gap.custom_minimum_size = Vector2(0, 64)
		gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(gap)
		var web_set := _menu_button("Set name", Color("f6c445"), func() -> void:
			_commit_name(_web_name_text(), note)
		, 420, 18)
		web_set.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(web_set)
		var again := _menu_button("Type", Color("f3e6c8"), _open_web_name, 420, 18)
		again.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(again)
	else:
		var field := LineEdit.new()
		field.placeholder_text = Tr.t("Name")
		field.max_length = 16
		field.custom_minimum_size = Vector2(420, 52)
		field.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		field.text_changed.connect(func(text: String) -> void:
			_keep_name_text(text, field)
		)
		field.text_submitted.connect(func(text: String) -> void:
			_commit_name(text, note)
		)
		box.add_child(field)
		var desk_set := _menu_button("Set name", Color("f6c445"), func() -> void:
			_commit_name(field.text, note)
		, 420, 18)
		desk_set.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(desk_set)
	var guest := _menu_button("Play as guest", Color("8d6a45"), _play_guest, 420, 18)
	guest.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(guest)
	if _web_touch():
		_open_web_name()


func _keep_name_text(text: String, field: LineEdit) -> void:
	var clean := _clean_name(text)
	if clean == text:
		return
	field.text = clean
	field.caret_column = clean.length()


func _commit_name(raw: String, note: Label) -> void:
	var clean := _clean_name(raw)
	if clean.length() < 2:
		note.text = Tr.t("Use 2 to 16 letters and numbers.")
		return
	game_name = clean
	if cleared > rank_cleared:
		rank_cleared = cleared
		rank_time = 0.0
	_save_progress()
	_close_web_name()
	_show_menu()


func _clean_name(raw: String) -> String:
	var clean := ""
	var text := raw.strip_edges()
	for i in text.length():
		var ch := text.substr(i, 1)
		var code := ch.unicode_at(0)
		var letter := (code >= 65 and code <= 90) or (code >= 97 and code <= 122)
		var digit := code >= 48 and code <= 57
		if (letter or digit) and clean.length() < 16:
			clean += ch
	return clean


func _board_problem() -> String:
	var err: String = Cloud.last_error
	if err == "Could not load the ranking.":
		return err
	if err == "Could not reach Google.":
		return err
	if err == "Google sign-in is not ready.":
		return err
	if err == "Could not read the ranking.":
		return err
	if err == "Sign in with Google to see the ranking.":
		return err
	return ""


func _show_rank() -> void:
	profile_own = false
	rank_wait = _board_problem() == ""
	_paint_rank(true)


func _paint_rank(fetch: bool) -> void:
	screen = "rank"
	var box := _open_page("Ranking")
	var hint := UiSkin.label("A higher level ranks first. The same level ranks the shorter time first.", 16, Color("6b3a32"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(hint)
	var list := _page_list(box)
	if rank_rows.is_empty():
		var message := "No names yet."
		var problem: String = _board_problem()
		if problem != "":
			message = problem
		elif rank_wait or fetch:
			message = "Loading the ranking."
		var empty := UiSkin.label(message, 18, Color("1c140e"))
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		empty.mouse_filter = Control.MOUSE_FILTER_IGNORE
		list.add_child(empty)
	else:
		var level_head := UiSkin.label("Level ranking", 20, Color("6b3a32"))
		level_head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		level_head.mouse_filter = Control.MOUSE_FILTER_IGNORE
		list.add_child(level_head)
		for item in rank_rows:
			if not (item is Dictionary):
				continue
			var row: Dictionary = item
			var place := _whole(row.get("place", 0), 0)
			var tag := _rank_tag(_whole(row.get("best_rank", 0), 0))
			var line := "%d   %s" % [place, str(row.get("name", ""))]
			if tag != "":
				line += "   " + Tr.t(tag)
			line += "\n" + _rank_progress(_whole(row.get("cleared", 0), 0), _seconds(row.get("clear_time", 0.0)))
			var entry := _menu_button(line, Color("f6c445"), _open_ranked.bind(row.duplicate(true)), 420, 16)
			entry.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			entry.clip_text = false
			entry.custom_minimum_size = Vector2(0, 78)
			entry.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			list.add_child(entry)
		var invasion_head := UiSkin.label("Invasion ranking", 20, Color("6b3a32"))
		invasion_head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		invasion_head.mouse_filter = Control.MOUSE_FILTER_IGNORE
		list.add_child(invasion_head)
		var invasion_hint := UiSkin.label("A first invasion match starts at 1000. A win adds 50. A loss takes 50.", 16, Color("6b3a32"))
		invasion_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		invasion_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		invasion_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
		list.add_child(invasion_hint)
		var invasion_rows: Array = []
		for item in rank_rows:
			if item is Dictionary and bool((item as Dictionary).get("invasion_played", false)):
				invasion_rows.append((item as Dictionary).duplicate(true))
		if invasion_rows.is_empty():
			var none := UiSkin.label("No invasion scores yet.", 18, Color("1c140e"))
			none.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			none.mouse_filter = Control.MOUSE_FILTER_IGNORE
			list.add_child(none)
		invasion_rows.sort_custom(_invasion_before)
		for inv_i in invasion_rows.size():
			var inv_row: Dictionary = invasion_rows[inv_i]
			inv_row["place"] = inv_i + 1
			var inv_score := _invasion_points(inv_row)
			var inv_line := "%d   %s\n%s" % [inv_i + 1, str(inv_row.get("name", "")), Tr.t("Invasion %d" % inv_score)]
			var inv_entry := _menu_button(inv_line, Color("7ec8ff"), _open_ranked.bind(inv_row.duplicate(true)), 420, 16)
			inv_entry.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			inv_entry.clip_text = false
			inv_entry.custom_minimum_size = Vector2(0, 72)
			inv_entry.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			list.add_child(inv_entry)
	var back := _menu_button("Back", Color("e6c36a"), _show_menu)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)
	if fetch:
		Cloud.load_board()


func _open_ranked(row: Dictionary) -> void:
	profile_from_rank = true
	var own := Cloud.signed_in and str(row.get("uid", "")) == Cloud.uid()
	if own and favorite == "":
		_show_picker()
		return
	_show_profile(row, true)


func _show_own_profile() -> void:
	profile_from_rank = false
	if favorite == "":
		_show_picker()
		return
	_show_profile(_self_view(), false)


func _show_profile(row: Dictionary, from_rank: bool) -> void:
	profile_from_rank = from_rank
	var own := Cloud.signed_in and str(row.get("uid", "")) == Cloud.uid()
	if own:
		if favorite == "":
			_show_picker()
			return
		row = _self_view()
	profile_own = own
	viewing = row.duplicate(true)
	screen = "profile"
	var title := _clean_name(str(viewing.get("name", "")))
	if title == "":
		title = Tr.t("Profile")
	if own:
		title += Tr.t("   ·   Hero rank %d" % _rank_of("hero"))
	var box := _open_page(title, true)
	var tag := _rank_tag(_whole(viewing.get("best_rank", 0), 0))
	var place := _whole(viewing.get("place", 0), 0)
	var line := ""
	if tag != "":
		line = Tr.t(tag)
	if place > 0:
		var place_text: String = Tr.t("Place %d" % place)
		line = place_text if line == "" else line + "   " + place_text
	elif line == "":
		line = Tr.t("Not ranked yet")
	var rank_label := UiSkin.label(line, 22, Color("6b3a32"))
	rank_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rank_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(rank_label)
	var road := UiSkin.label(_rank_progress(_whole(viewing.get("cleared", 0), 0), _seconds(viewing.get("clear_time", 0.0))), 16, Color("1c140e"))
	road.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	road.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(road)
	if bool(viewing.get("invasion_played", false)):
		var invasion_line := UiSkin.label("Invasion %d" % _invasion_points(viewing), 16, Color("1c140e"))
		invasion_line.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		invasion_line.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(invasion_line)
	var portraits := HBoxContainer.new()
	portraits.alignment = BoxContainer.ALIGNMENT_CENTER
	portraits.add_theme_constant_override("separation", 18)
	portraits.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(portraits)
	var worn_dress: String = str(viewing.get("hero_dress", ""))
	if worn_dress != "school" and worn_dress != "night" and not Armory.is_fancy(worn_dress):
		worn_dress = ""
	var gear: Array = _held_weapons() if own else []
	_add_portrait(portraits, "hero", bool(viewing.get("hero_sheet", false)), false, "Hero", worn_dress, gear)
	var fav := str(viewing.get("favorite", ""))
	if _roster_known(fav):
		var skin := _draw_skin(fav, str(viewing.get("favorite_skin", "")), own)
		_add_portrait(portraits, fav, skin == "sheet", skin == "navy", "Favourite")
	else:
		var missing := UiSkin.label("No favourite yet.", 16, Color("6b3a32"))
		missing.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		missing.mouse_filter = Control.MOUSE_FILTER_IGNORE
		portraits.add_child(missing)
	if own:
		var change := _menu_button("Change favourite", Color("f6c445"), _show_picker, 420, 18)
		change.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		box.add_child(change)
	var back := _menu_button("Back", Color("f3e6c8"), _back_profile)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _back_profile() -> void:
	profile_own = false
	if profile_from_rank:
		_show_rank()
	else:
		_show_menu()


func _show_picker() -> void:
	screen = "profile"
	profile_own = true
	var box := _open_page("Favourite")
	var hint := UiSkin.label("Choose a favourite. If you own its skin, the profile wears it.", 16, Color("6b3a32"))
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(hint)
	var list := _page_list(box)
	for entry in roster:
		if not (entry is Dictionary):
			continue
		var unit: Dictionary = entry
		var id := str(unit.get("id", ""))
		if (id == "absorber" and absorber_level < 1) or not _roster_known(id):
			continue
		list.add_child(_menu_button(str(unit.get("short", id)), Color("f6c445"), _pick_favorite.bind(id), 420, 18))
	var back := _menu_button("Back", Color("f3e6c8"), _back_from_picker)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _back_from_picker() -> void:
	if favorite != "":
		_show_profile(_self_view(), profile_from_rank)
		return
	profile_own = false
	if profile_from_rank:
		_show_rank()
	else:
		_show_menu()


func _pick_favorite(id: String) -> void:
	if not _roster_known(id):
		return
	favorite = id
	favorite_skin = _favorite_skin_for(id)
	_save_progress()
	_show_profile(_self_view(), profile_from_rank)


func _add_portrait(parent: Node, kind: String, sheet: bool, navy: bool, caption: String, dress: String = "", gear: Array = []) -> void:
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 4)
	var title := UiSkin.label(caption, 18, Color("6b3a32"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(title)
	var pic := Portrait.new()
	pic.kind = kind
	pic.sheet = sheet
	pic.navy = navy
	pic.dress = dress
	pic.held = gear
	var well := _preview_well(pic, 180, 260)
	well.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	well.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(well)
	parent.add_child(column)


func _hero_portrait_dress() -> String:
	var fancy := _fancy_worn()
	if fancy != "":
		return fancy
	if bool(sheet_worn.get("hero_nc", false)):
		return "night"
	if bool(sheet_worn.get("hero_school", false)):
		return "school"
	return ""


func _self_view() -> Dictionary:
	var place := 0
	for item in rank_rows:
		if item is Dictionary and str(item.get("uid", "")) == Cloud.uid():
			place = _whole(item.get("place", 0), 0)
			break
	return {
		"uid": Cloud.uid(),
		"name": game_name,
		"cleared": rank_cleared,
		"clear_time": rank_time,
		"favorite": favorite,
		"favorite_skin": favorite_skin,
		"hero_sheet": bool(sheet_worn.get("hero", false)),
		"hero_dress": _hero_portrait_dress(),
		"saber_worn": "none",
		"best_rank": best_rank,
		"place": place,
		"invasion_score": invasion_score,
		"invasion_played": invasion_played,
	}


func _on_board(rows: Array) -> void:
	rank_wait = false
	var kept: Array = []
	for item in rows:
		if not (item is Dictionary):
			continue
		var source: Dictionary = item
		var named := _clean_name(str(source.get("name", "")))
		if named.length() < 2:
			continue
		source["name"] = named
		kept.append(source)
	kept.sort_custom(_rank_before)
	var raised := false
	for i in kept.size():
		var placed: Dictionary = kept[i]
		var place := i + 1
		placed["place"] = place
		if Cloud.signed_in and str(placed.get("uid", "")) == Cloud.uid():
			var stored := clampi(_whole(placed.get("best_rank", 0), 0), 0, 100000)
			var history := stored
			if best_rank > 0 and (history == 0 or best_rank < history):
				history = best_rank
			if history == 0 or place < history:
				best_rank = place
				raised = true
			else:
				best_rank = history
			placed["best_rank"] = best_rank
		kept[i] = placed
	rank_rows = kept
	if raised:
		_save_progress()
	if screen == "rank":
		_paint_rank(false)
	elif screen == "profile" and profile_own:
		_show_profile(_self_view(), profile_from_rank)


func _rank_before(a: Variant, b: Variant) -> bool:
	var left: Dictionary = {}
	var right: Dictionary = {}
	if a is Dictionary:
		left = a
	if b is Dictionary:
		right = b
	var left_level := _whole(left.get("cleared", 0), 0)
	var right_level := _whole(right.get("cleared", 0), 0)
	if left_level != right_level:
		return left_level > right_level
	var left_time := _seconds(left.get("clear_time", 0.0))
	var right_time := _seconds(right.get("clear_time", 0.0))
	var left_real := left_time > 0.0
	var right_real := right_time > 0.0
	if left_real != right_real:
		return left_real
	if left_real and right_real and not is_equal_approx(left_time, right_time):
		return left_time < right_time
	return str(left.get("name", "")) < str(right.get("name", ""))


func _on_profile(data: Dictionary) -> void:
	held_profile = data.duplicate()
	if Cloud.uid() != "" and applied_uid != Cloud.uid():
		if screen == "start":
			_show_start()
		return
	_apply_profile(data)
	if screen == "start":
		_show_start()
		return
	if screen == "opening" or screen == "name" or screen == "menu":
		_show_menu()


func _apply_profile(data: Dictionary) -> void:
	var cloud_name := _clean_name(str(data.get("name", "")))
	var cloud_level := clampi(_whole(data.get("cleared", 0), 0), 0, Levels.count())
	var cloud_time := _seconds(data.get("clear_time", 0.0))
	var profile_version := _whole(data.get("story_version", 0), 0)
	if data.has("invasion_score"):
		invasion_score = _bound_invasion(_whole(data.get("invasion_score", 1000), 1000))
		invasion_played = true
	if cloud_name.length() >= 2:
		game_name = cloud_name
		if profile_version >= Story.CAMPAIGN and _better_record(cloud_level, cloud_time, rank_cleared, rank_time):
			rank_cleared = cloud_level
			rank_time = cloud_time
		var fav := str(data.get("favorite", ""))
		favorite = fav if Story.known_ids(cleared).has(fav) else ""
		favorite_skin = _draw_skin(favorite, str(data.get("favorite_skin", "")), false)
		var cloud_best := clampi(_whole(data.get("best_rank", 0), 0), 0, 100000)
		if cloud_best > 0 and (best_rank == 0 or cloud_best < best_rank):
			best_rank = cloud_best
	else:
		game_name = ""
		favorite = ""
		favorite_skin = ""
		best_rank = 0
	if cleared > rank_cleared:
		rank_cleared = cleared
		rank_time = 0.0
	_save_progress()


func _push_profile() -> void:
	if game_name.length() < 2:
		return
	Cloud.push_profile(_profile_body())


func _profile_body() -> Dictionary:
	var skin := _draw_skin(favorite, favorite_skin, false)
	return {
		"name": game_name,
		"cleared": rank_cleared,
		"clear_time": rank_time,
		"favorite": favorite if _roster_known(favorite) else "",
		"favorite_skin": skin,
		"hero_sheet": bool(sheet_worn.get("hero", false)),
		"saber_worn": "none",
		"best_rank": best_rank,
		"story_version": Story.VERSION,
	}


func _invasion_points(row: Dictionary) -> int:
	if not row.has("invasion_score"):
		return 1000
	return _bound_invasion(_whole(row.get("invasion_score", 1000), 1000))


func _bound_invasion(score: int) -> int:
	return clampi(score, 0, 1000000)


func _invasion_before(a: Variant, b: Variant) -> bool:
	var left: Dictionary = {}
	var right: Dictionary = {}
	if a is Dictionary:
		left = a
	if b is Dictionary:
		right = b
	var left_score := _invasion_points(left)
	var right_score := _invasion_points(right)
	if left_score != right_score:
		return left_score > right_score
	var left_name := str(left.get("name", ""))
	var right_name := str(right.get("name", ""))
	if left_name != right_name:
		return left_name < right_name
	return str(left.get("uid", "")) < str(right.get("uid", ""))


func invasion_is_drill() -> bool:
	return invasion_drill


func invasion_now() -> int:
	return invasion_score


func note_invasion(defender_won: bool) -> int:
	if invasion_drill:
		return invasion_score
	var mine := 50 if defender_won else -50
	invasion_played = true
	var before := invasion_score
	invasion_score = _bound_invasion(before + mine)
	_save_progress()
	if Cloud.signed_in:
		Cloud.shift_invasion(Cloud.uid(), mine, before)
		if invasion_remote and invasion_attacker != "" and invasion_attacker != Cloud.uid():
			Cloud.shift_invasion(invasion_attacker, -mine, 1000)
	return invasion_score


func _note_rank(level_index: int, elapsed: float) -> bool:
	var used := clampf(elapsed, 0.0, 86400.0)
	if level_index > rank_cleared:
		rank_cleared = level_index
		rank_time = used
		return true
	if level_index == rank_cleared and used > 0.0 and (rank_time <= 0.0 or used < rank_time):
		rank_time = used
		return true
	return false


func _better_record(level_a: int, time_a: float, level_b: int, time_b: float) -> bool:
	if level_a != level_b:
		return level_a > level_b
	if time_a > 0.0 and time_b <= 0.0:
		return true
	if time_a > 0.0 and time_b > 0.0 and time_a < time_b:
		return true
	return false


func _roster_known(id: String) -> bool:
	if id == "":
		return false
	for entry in roster:
		if entry is Dictionary and str(entry.get("id", "")) == id:
			return true
	return false


func _favorite_skin_for(id: String) -> String:
	if bool(sheet_owned.get(id, false)):
		return "sheet"
	return ""


func _draw_skin(id: String, stored: String, own: bool) -> String:
	var skin := stored
	if skin != "sheet":
		skin = ""
	if id == "":
		return ""
	if own and skin == "sheet" and not bool(sheet_owned.get(id, false)):
		skin = ""
	return skin


func _rank_tag(rank: int) -> String:
	if rank == 1:
		return "No.1"
	if rank == 2:
		return "No.2"
	if rank == 3:
		return "No.3"
	if rank >= 4 and rank <= 5:
		return "Top 5"
	if rank >= 6 and rank <= 10:
		return "Top 10"
	return ""


func _rank_progress(level_index: int, seconds: float) -> String:
	var road := Tr.t(_road_name(level_index))
	var clock := Tr.t(_format_time(seconds))
	if level_index < 1:
		return road + "   " + clock
	return Tr.t("Level %d" % level_index) + "   " + road + "   " + clock


func _road_name(level_index: int) -> String:
	if level_index < 1:
		return "No level yet"
	var row: Dictionary = Levels.level(level_index)
	return str(row.get("name", "Road %d" % level_index))


func _format_time(seconds: float) -> String:
	if seconds <= 0.0:
		return "no time"
	var whole := int(seconds)
	var mins := int(whole / 60.0)
	var secs := whole % 60
	if mins > 0:
		return "%d:%02d" % [mins, secs]
	return "%d s" % secs


func _seconds(value: Variant) -> float:
	if value is int or value is float:
		return clampf(float(value), 0.0, 86400.0)
	if str(value).is_valid_float():
		return clampf(float(str(value)), 0.0, 86400.0)
	return 0.0


func _pack_seen(bag: Dictionary) -> String:
	var parts: PackedStringArray = PackedStringArray()
	for key in bag.keys():
		var id := str(key).strip_edges()
		if id != "":
			parts.append(id)
	return ",".join(parts)


func _cloud_seen() -> String:
	var stripped: Dictionary = {}
	for key in story_seen.keys():
		var id := str(key)
		if id != "" and not id.begins_with("nv:"):
			stripped[id] = true
	var packed := _pack_seen(stripped)
	while packed.length() > 2000:
		var cut := packed.rfind(",")
		if cut < 0:
			return ""
		packed = packed.substr(0, cut)
	return packed


func _drop_nv() -> void:
	var drop: Array = []
	for key in story_seen.keys():
		var id := str(key)
		if id.begins_with("nv:"):
			drop.append(id)
	for id in drop:
		story_seen.erase(id)


func _adopt_early(cfg: ConfigFile, packed_token: String) -> void:
	early_fresh = false
	var stored_early := ""
	if cfg != null and cfg.has_section_key("progress", "early"):
		stored_early = str(cfg.get_value("progress", "early", ""))
	var story_token := packed_token
	var drop: Array = []
	for key in story_seen.keys():
		var seen_key := str(key)
		if seen_key.begins_with("nv:"):
			drop.append(seen_key)
			if story_token == "":
				story_token = seen_key
	for gone in drop:
		story_seen.erase(gone)
	if story_token != "" and Early.apply_token(story_token):
		return
	if stored_early != "" and Early.apply_token(stored_early):
		return
	Early.roll()
	early_fresh = true


func _toggle_fullscreen() -> void:
	# The browser grants fullscreen only inside this press, so the canvas call is first.
	if OS.has_feature("web") or OS.get_name() == "Web":
		JavaScriptBridge.eval(WEB_FULLSCREEN, true)
		Sfx.play("click", 1.0, -6.0)
		return
	if DisplayServer.get_name() != "headless":
		var mode := DisplayServer.window_get_mode()
		if mode == DisplayServer.WINDOW_MODE_FULLSCREEN or mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	Sfx.play("click", 1.0, -6.0)


func _unpack_seen(text: String) -> Dictionary:
	var bag: Dictionary = {}
	if text == "":
		return bag
	for part in text.split(",", false):
		var id := str(part).strip_edges()
		if id != "":
			bag[id] = true
	return bag


func _pack_keys(bag: Dictionary) -> String:
	var parts: PackedStringArray = PackedStringArray()
	for key in bag.keys():
		var id := str(key)
		if _known_skin(id):
			parts.append(id)
	return ",".join(parts)


func _unpack_keys(text: String) -> Dictionary:
	var bag: Dictionary = {}
	if text == "":
		return bag
	var parts: PackedStringArray = text.split(",", false)
	for part in parts:
		var id := str(part).strip_edges()
		if _known_skin(id):
			bag[id] = true
	return bag


func _bind_net() -> void:
	if Net.lobby_changed.is_connected(_on_lobby):
		return
	Net.lobby_changed.connect(_on_lobby)
	Net.linked.connect(_on_duel_linked)
	Net.dropped.connect(_on_duel_dropped)
	Net.loadout_got.connect(_on_loadout_got)
	Net.terms_got.connect(_on_terms)
	Net.begin_match.connect(_on_begin_match)
	Net.reselect_got.connect(_on_reselect)
	Net.rematch_got.connect(_on_rematch)


func _duel_probe() -> void:
	var six: Array = ["sword", "archer", "shield", "lancer", "berserker", "heal"]
	var other: Array = ["saber", "horse", "assassin", "suicide", "level", "sword"]
	screen = "battle"
	_clear_screens()
	var battle = BattleScript.new()
	battle.duel_probe = true
	add_child(battle)
	_arm_battle(battle)
	battle.begin_duel(six, other, 0, true, {})


func _show_duel() -> void:
	if not _duel_is_open():
		_show_menu()
		return
	screen = "duel"
	_clear_screens()
	duel_status = null
	duel_code = null
	duel_address = null
	var box := _open_page("1 vs 1")
	var lead_text := "Both sides are the clan. Each ninja chooses 6. The absorber joins after the Brightness collection unlocks it. Value, calls, roads, wind, and the hero are the same on both sides."
	if OS.has_feature("web"):
		lead_text = "Press Find opponent. The game looks for one other ninja and connects. Each ninja then chooses 6. The absorber joins after the Brightness collection unlocks it."
	var lead := UiSkin.label(lead_text, 16, Color("3a2a22"))
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(lead)
	duel_status = UiSkin.label(Net.status, 16, Color("1c140e"))
	duel_status.autowrap_mode = TextServer.AUTOWRAP_WORD
	duel_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(duel_status)
	if Net.live:
		var live_terms := UiSkin.label(_duel_terms_line(), 16, Color("6b3a32"))
		live_terms.autowrap_mode = TextServer.AUTOWRAP_WORD
		live_terms.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(live_terms)
		box.add_child(_menu_button("Choose 6", Color("f6c445"), _show_select, 420))
		box.add_child(_menu_button("Leave", Color("6b3a32"), show_title, 220, 18))
		return
	var own_text := "Your ranks  ·  on" if duel_choice != "max" else "Your ranks"
	var max_text := "Maximum  ·  on" if duel_choice == "max" else "Maximum"
	box.add_child(_menu_button(own_text, Color("f6c445"), _set_duel_choice.bind("own"), 420))
	box.add_child(_menu_button(max_text, Color("fff6e4"), _set_duel_choice.bind("max"), 420))
	if OS.has_feature("web"):
		box.add_child(_menu_button("Find opponent", Color("f6c445"), Net.find_opponent, 420))
	else:
		box.add_child(_menu_button("Host", Color("f6c445"), Net.host_match, 420))
		duel_address = LineEdit.new()
		duel_address.placeholder_text = "127.0.0.1"
		duel_address.text = "127.0.0.1"
		duel_address.custom_minimum_size = Vector2(0, 48)
		duel_address.alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(duel_address)
		box.add_child(_menu_button("Join", Color("f6c445"), _join_duel, 420))
	box.add_child(_menu_button("Back", Color("f3e6c8"), show_title, 220, 18))


func _join_duel() -> void:
	var ip := "127.0.0.1"
	if duel_address != null:
		ip = duel_address.text
	Net.join_address(ip)


func _on_lobby() -> void:
	if screen != "duel" or duel_status == null or not is_instance_valid(duel_status):
		return
	duel_status.text = Tr.t(Net.status)
	if duel_code != null and is_instance_valid(duel_code) and Net.code != "" and duel_code.text != Net.code:
		duel_code.text = Net.code
		duel_code.release_focus()


func _on_duel_linked() -> void:
	picking_duel = true
	duel_started = false
	duel_sent = false
	left_ids = []
	right_ids = []
	left_rank_pack = ""
	right_rank_pack = ""
	if Net.role == "host":
		duel_mode = duel_choice
		terms_known = true
		Net.announce_terms(duel_mode)
	else:
		duel_mode = "own"
		terms_known = false
	_show_select()


func _on_duel_dropped() -> void:
	_drop_battle()
	picking_duel = false
	duel_started = false
	duel_sent = false
	_show_duel()


func _ready_duel() -> void:
	duel_sent = true
	if start_button != null:
		start_button.disabled = true
	if count_label != null:
		count_label.text = Tr.t("Waiting for the other ninja.")
	Net.announce_loadout(loadout.duplicate(), _worn_ids(), saber_worn == "navy", _pack_ranks(), duel_mode)


func _worn_ids() -> Array:
	var out: Array = []
	for key in sheet_worn.keys():
		if bool(sheet_worn[key]):
			out.append(str(key))
	return out


func _on_terms(mode: String) -> void:
	duel_mode = "max" if mode == "max" else "own"
	terms_known = true
	if screen == "select" and picking_duel:
		_show_select()


func _on_loadout_got(side: int, ids: Array, sheets: Array, navy: bool, ranks: String, mode: String) -> void:
	if Net.role != "host" or duel_started:
		return
	var skin := {"sheets": sheets.duplicate(), "navy": navy}
	if side == 0:
		left_ids = ids.duplicate()
		left_skin = skin
		left_rank_pack = ranks
		if mode == "max" or mode == "own":
			duel_mode = mode
	else:
		right_ids = ids.duplicate()
		right_skin = skin
		right_rank_pack = ranks
	if left_ids.size() == 6 and right_ids.size() == 6:
		duel_started = true
		Net.announce_start(left_ids, right_ids, {
			"left": left_skin,
			"right": right_skin,
			"mode": duel_mode,
			"left_ranks": left_rank_pack,
			"right_ranks": right_rank_pack,
		})


func _on_begin_match(left: Array, right: Array, skins: Dictionary) -> void:
	duel_left = left.duplicate()
	duel_right = right.duplicate()
	duel_skins = skins.duplicate(true)
	_launch_duel()


func _launch_duel() -> void:
	if _harness():
		_open_duel()
		return
	var squads: Array = [
		{"ids": duel_left.duplicate(), "pack": _duel_pack("left"), "session": false},
		{"ids": duel_right.duplicate(), "pack": _duel_pack("right"), "session": false},
	]
	load_fight(Callable(self, "_open_duel"), squads)


func _duel_pack(which: String) -> Dictionary:
	var raw: Variant = duel_skins.get(which, {})
	if raw is Dictionary:
		return raw
	return {}


func _open_duel() -> void:
	var side := 0 if Net.role != "guest" else 1
	var local_ids: Array = duel_left if side == 0 else duel_right
	var other: Array = duel_right if side == 0 else duel_left
	screen = "battle"
	loadout = local_ids.duplicate()
	_clear_screens()
	_drop_battle()
	var battle = BattleScript.new()
	add_child(battle)
	_arm_battle(battle)
	battle.begin_duel(local_ids, other, side, side == 0, duel_skins)


func _on_reselect() -> void:
	Engine.time_scale = 1.0
	duel_started = false
	duel_sent = false
	left_ids = []
	right_ids = []
	left_rank_pack = ""
	right_rank_pack = ""
	_drop_battle()
	picking_duel = true
	_show_select()


func _on_rematch() -> void:
	Engine.time_scale = 1.0
	if duel_left.size() != 6 or duel_right.size() != 6:
		return
	_launch_duel()


func _show_invasion() -> void:
	invasion_found = false
	invasion_remote = false
	invasion_owner = ""
	invasion_wait = false
	screen = "invasion"
	var box := _open_page("Invasion")
	invasion_drill = false
	var lead := UiSkin.label("You build five waves, then save them.", 16, Color("3a2a22"))
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lead.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(lead)
	var second := UiSkin.label("Try that attack yourself, or search for another player's attack and fight it on the three roads.", 16, Color("3a2a22"))
	second.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	second.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	second.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(second)
	if invasion_note != "":
		var note := UiSkin.label(invasion_note, 16, Color("8d3a4a"))
		note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		note.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.add_child(note)
		invasion_note = ""
	box.add_child(_menu_button("Set the attack", Color("f6c445"), _show_invasion_attack, 420))
	box.add_child(_menu_button("Try my attack", Color("f6c445"), _try_own_invasion, 420))
	box.add_child(_menu_button("Defend", Color("f6c445"), _show_invasion_defend, 420))
	var back := _menu_button("Back", Color("f3e6c8"), _show_menu, 220, 18)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _show_invasion_attack() -> void:
	screen = "invasion_attack"
	_clear_screens()
	var box := _mount_card(36, 36, 22, 14)
	var head := HBoxContainer.new()
	head.alignment = BoxContainer.ALIGNMENT_CENTER
	head.add_theme_constant_override("separation", 12)
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(head)
	var desk := InvasionDesk.new()
	var back := _menu_button("Back", Color("f3e6c8"), _show_invasion, 280, 18)
	back.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	head.add_child(back)
	var title := UiSkin.label("Invasion", 32, Color("f2c14e"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title.add_theme_constant_override("outline_size", 8)
	title.add_theme_color_override("font_outline_color", Color("7a4a16"))
	head.add_child(title)
	var save := _menu_button("Save the plan", Color("f6c445"), desk.request_save, 280, 18)
	save.custom_minimum_size = Vector2(280, 58)
	save.size_flags_horizontal = Control.SIZE_SHRINK_END
	head.add_child(save)
	var ids: Array = _invasion_roster()
	desk.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	desk.size_flags_vertical = Control.SIZE_EXPAND_FILL
	desk.custom_minimum_size = Vector2(0, 280)
	box.add_child(desk)
	desk.saved.connect(_on_invasion_saved)
	desk.open(ids, Invasion.read_plan(invasion_waves, invasion_gems, invasion_skills, ids))


func _show_invasion_defend() -> void:
	if absorber_level < 1:
		invasion_squad.erase("absorber")
	screen = "invasion_defend"
	var box := _open_page("Invasion")
	var lead := UiSkin.label(_invasion_status(), 16, Color("3a2a22"))
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lead.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(lead)
	if not invasion_wait:
		if not invasion_found:
			box.add_child(_menu_button("Search", Color("f6c445"), _search_invasion, 420))
		else:
			var pick := UiSkin.label("Choose 6. Only these six can be called.", 16, Color("3a2a22"))
			pick.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			pick.mouse_filter = Control.MOUSE_FILTER_IGNORE
			box.add_child(pick)
			var tally := UiSkin.label("%d / 6" % invasion_squad.size(), 18, Color("1c140e"))
			tally.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			tally.mouse_filter = Control.MOUSE_FILTER_IGNORE
			box.add_child(tally)
			var scroll := ScrollContainer.new()
			scroll.custom_minimum_size = Vector2(680, 320)
			scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
			box.add_child(scroll)
			var grid := GridContainer.new()
			grid.columns = 4
			grid.add_theme_constant_override("h_separation", 8)
			grid.add_theme_constant_override("v_separation", 8)
			scroll.add_child(grid)
			for raw_id in _invasion_defend_roster():
				var unit_id := str(raw_id)
				var entry := Catalog.find_in(roster, unit_id)
				if entry.is_empty():
					entry = Catalog.find_in(Catalog.enemy_roster(), unit_id)
				var short_name := unit_id
				if not entry.is_empty():
					short_name = str(entry.get("short", unit_id))
				var price := Invasion.cost_of(unit_id)
				var choice := Button.new()
				choice.text = "%s  %d" % [Tr.t(short_name), price]
				choice.focus_mode = Control.FOCUS_NONE
				choice.custom_minimum_size = Vector2(156, 44)
				var chosen := invasion_squad.has(unit_id)
				if chosen:
					UiSkin.apply(choice, Color("f6c445"), 15, Color("5c3b12"))
				else:
					UiSkin.apply(choice, Color("f3e6c8"), 15, Color("3a2a22"))
				choice.pressed.connect(_toggle_invasion_id.bind(unit_id))
				grid.add_child(choice)
			var fight := _menu_button("Fight", Color("f6c445"), _launch_invasion, 420)
			if invasion_squad.size() != 6:
				fight.disabled = true
				_solid_disabled(fight, Color("a9b8c9"), Color("3e4a57"))
			box.add_child(fight)
	var back := _menu_button("Back", Color("f3e6c8"), _show_invasion, 220, 18)
	back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	box.add_child(back)


func _try_own_invasion() -> void:
	var plan := Invasion.read_plan(invasion_waves, invasion_gems, invasion_skills, _invasion_roster())
	if Invasion.plan_ids(plan).is_empty():
		invasion_note = "Save an attack first. Then you can try it."
		_show_invasion()
		return
	invasion_plan = plan
	invasion_found = true
	invasion_remote = false
	invasion_owner = ""
	invasion_attacker = ""
	invasion_drill = true
	invasion_wait = false
	_show_invasion_defend()


func _invasion_status() -> String:
	if invasion_drill:
		return "This is your own attack. The ranking does not change."
	if invasion_wait:
		return "Searching for a saved attack."
	if invasion_remote:
		if invasion_owner == "":
			return "A saved attack by another player is ready."
		return Tr.t("A saved attack by %s is ready.") % invasion_owner
	if invasion_found:
		return "No other saved invasion was found. A built-in attack is ready."
	return "Search for another player's saved attack, then fight it on the three roads."


func _search_invasion() -> void:
	if not Cloud.signed_in:
		_use_builtin_invasion()
		_show_invasion_defend()
		return
	invasion_wait = true
	invasion_left = 20.0
	invasion_found = false
	invasion_remote = false
	invasion_owner = ""
	invasion_attacker = ""
	invasion_drill = false
	_show_invasion_defend()
	Cloud.search_invasions()


func _use_builtin_invasion() -> void:
	invasion_plan = Invasion.fallback_plan()
	invasion_found = true
	invasion_remote = false
	invasion_owner = ""
	invasion_attacker = ""
	invasion_drill = false
	invasion_wait = false


func _on_invasions(rows: Array) -> void:
	if not invasion_wait:
		return
	invasion_wait = false
	var choices: Array = []
	var mine := Cloud.uid()
	for item in rows:
		if not (item is Dictionary):
			continue
		var row: Dictionary = item
		var row_uid := str(row.get("uid", ""))
		if row_uid == "" or row_uid == mine:
			continue
		var loaded := Invasion.unpack_text(str(row.get("plan", "")))
		if Invasion.plan_ids(loaded).is_empty():
			continue
		choices.append({"plan": loaded, "name": _invasion_name(str(row.get("name", ""))), "uid": row_uid})
	if choices.is_empty():
		_use_builtin_invasion()
	else:
		var picked: Variant = choices[randi() % choices.size()]
		_take_invasion_choice(picked)
	if screen == "invasion_defend":
		_show_invasion_defend()


func _take_invasion_choice(picked: Variant) -> void:
	invasion_plan = Invasion.fallback_plan()
	invasion_owner = ""
	invasion_attacker = ""
	invasion_remote = false
	invasion_drill = false
	invasion_found = true
	if not (picked is Dictionary):
		return
	var pick: Dictionary = picked
	var body: Variant = pick.get("plan", {})
	if not (body is Dictionary):
		return
	var plan: Dictionary = body
	if Invasion.plan_ids(plan).is_empty():
		return
	invasion_plan = plan
	invasion_owner = str(pick.get("name", ""))
	invasion_attacker = str(pick.get("uid", ""))
	invasion_remote = true


func _invasion_name(raw: String) -> String:
	var cleaned := _clean_name(raw)
	if cleaned.length() < 2:
		return ""
	return cleaned


func _on_invasion_saved(waves_text: String, gems_text: String, skills_text: String) -> void:
	invasion_waves = waves_text
	invasion_gems = gems_text
	invasion_skills = skills_text
	_save_progress()
	if not Cloud.signed_in:
		return
	var shared := Invasion.share_text(invasion_waves, invasion_gems, invasion_skills)
	if shared != "":
		Cloud.push_invasion(shared)


func _toggle_invasion_id(unit_id: String) -> void:
	if unit_id == "absorber" and absorber_level < 1:
		return
	if invasion_squad.has(unit_id):
		invasion_squad.erase(unit_id)
	elif invasion_squad.size() < 6:
		invasion_squad.append(unit_id)
	if screen == "invasion_defend":
		_show_invasion_defend()


func _launch_invasion() -> void:
	if absorber_level < 1:
		invasion_squad.erase("absorber")
	if invasion_squad.size() != 6:
		return
	if invasion_plan.is_empty():
		invasion_plan = Invasion.fallback_plan()
	var ids: Array = invasion_squad.duplicate()
	var foe_ids: Array = Invasion.plan_ids(invasion_plan)
	if has_method("load_fight") and not _harness():
		var squads: Array = [
			{"ids": ids.duplicate(), "pack": {}, "session": true},
			{"ids": foe_ids, "pack": {}, "session": false},
		]
		call("load_fight", Callable(self, "_open_invasion"), squads)
		return
	_open_invasion()


func _open_invasion() -> void:
	var ids: Array = invasion_squad.duplicate()
	screen = "battle"
	loadout = ids.duplicate()
	_clear_screens()
	_drop_battle()
	var battle = BattleScript.new()
	add_child(battle)
	battle.rank_mode = "own"
	battle.rank_left = _rank_dictionary()
	_arm_battle(battle)
	battle.begin_invasion(invasion_plan, ids)


func invasion_again() -> void:
	Engine.time_scale = 1.0
	_drop_battle()
	invasion_wait = false
	invasion_found = true
	if invasion_plan.is_empty() or Invasion.plan_ids(invasion_plan).is_empty():
		_use_builtin_invasion()
	_show_invasion_defend()


func _invasion_roster() -> Array:
	var ids: Array = Invasion.roster(cleared, _invasion_met())
	if absorber_level >= 1 and not ids.has("absorber"):
		ids.append("absorber")
	return ids


func _invasion_defend_roster() -> Array:
	var ids: Array = []
	for raw in _invasion_roster():
		ids.append(str(raw))
	return ids


func _invasion_met() -> Array:
	var met: Array = []
	var seen: Dictionary = {}
	var last := mini(cleared, Levels.count())
	var level_i := 1
	while level_i <= last:
		var rules: Dictionary = Levels.level(level_i)
		var foes: Array = BattleScript.enemy_ids(level_i, rules, 0.0)
		for raw in foes:
			var ident := str(raw)
			if ident == "" or ident == "boss" or ident == "ling" or seen.has(ident):
				continue
			seen[ident] = true
			met.append(ident)
		level_i += 1
	return met


func _layout_check() -> void:
	layout_account = true
	cleared = 0
	unlocked = 1
	get_window().size = Vector2i(1280, 720)
	for _i in 2:
		await get_tree().process_frame
	_show_menu()
	for _i in 3:
		await get_tree().process_frame
	_open_home_settings()
	for _i in 3:
		await get_tree().process_frame
	var vp := get_viewport().get_visible_rect().size
	var play := _button_named(self, "Play")
	var play_ok := false
	var quit_b := _button_named(self, "Quit")
	var duel_b := _button_named(self, "1 vs 1")
	var invade_b := _button_named(self, "Invasion")
	var quit_ok := false
	var duel_ok := false
	var invade_ok := false
	if quit_b != null:
		var quit_rect := quit_b.get_global_rect()
		quit_ok = quit_rect.position.y >= 0.0 and quit_rect.end.y <= vp.y + 1.0
		print("TITLE quit=", quit_rect, " ok=", quit_ok)
	if duel_b != null:
		var duel_rect := duel_b.get_global_rect()
		var duel_locked := not _duel_is_open()
		duel_ok = duel_rect.position.y >= 0.0 and duel_rect.end.y <= vp.y + 1.0
		if duel_locked:
			duel_ok = duel_ok and bool(duel_b.get_meta("duel_locked", false))
		print("TITLE duel=", duel_rect, " locked=", duel_locked, " ok=", duel_ok)
	else:
		print("TITLE duel missing ok=false")
	var invade_name := ""
	if invade_b != null:
		var invade_rect := invade_b.get_global_rect()
		invade_name = invade_b.text
		invade_ok = invade_rect.position.x >= -1.0 and invade_rect.position.y >= -1.0 and invade_rect.end.x <= vp.x + 1.0 and invade_rect.end.y <= vp.y + 1.0 and invade_rect.size.x > 20.0 and invade_rect.size.y > 20.0
		print("TITLE invasion=", invade_rect, " ok=", invade_ok, " name=", invade_name)
	else:
		print("TITLE invasion missing ok=false")
	if play != null:
		var play_rect := play.get_global_rect()
		play_ok = play_rect.position.y >= 0.0 and play_rect.end.y <= vp.y + 1.0
		print("TITLE play=", play_rect, " vp=", vp, " ok=", play_ok)
	var play_name := ""
	var quit_name := ""
	var duel_name := ""
	if play != null:
		play_name = play.text
	if quit_b != null:
		quit_name = quit_b.text
	if duel_b != null:
		duel_name = duel_b.text
	var names_ok := play_name == "Play" and quit_name == "Quit" and duel_name == "1 vs 1"
	print("TITLE names=", names_ok, " play=", play_name, " quit=", quit_name, " duel=", duel_name)
	_show_how()
	for _i in 5:
		await get_tree().process_frame
	vp = get_viewport().get_visible_rect().size
	var how_back := _button_named(self, "Back")
	var how_ok := false
	if how_back != null:
		var how_rect := how_back.get_global_rect()
		how_ok = how_rect.position.y >= 0.0 and how_rect.end.y <= vp.y + 1.0 and how_rect.size.y > 20.0
		print("HOW back=", how_rect, " vp=", vp, " ok=", how_ok)
	var body_h := 0.0
	var scroll_h := 0.0
	var scroller := _find_scroll(self)
	if scroller != null and scroller.get_child_count() > 0:
		scroll_h = scroller.size.y
		var content := scroller.get_child(0)
		if content is Control:
			body_h = (content as Control).get_combined_minimum_size().y
	print("SCROLL content=", body_h, " view=", scroll_h)
	_show_levels()
	for _i in 5:
		await get_tree().process_frame
	vp = get_viewport().get_visible_rect().size
	var level_back := _button_named(self, "Back")
	var back_ok := false
	if level_back != null:
		var level_rect := level_back.get_global_rect()
		back_ok = level_rect.position.y >= 0.0 and level_rect.end.y <= vp.y + 1.0
		print("LEVELS back=", level_rect, " vp=", vp, " ok=", back_ok)
	var roads := 0
	var first_open := false
	var saw_end := false
	var last_name := str(Levels.level(Levels.count()).get("name", ""))
	for node in _collect_buttons(self):
		var b: Button = node
		if b.text == "Back":
			continue
		roads += 1
		if b.text.find("First road") >= 0 and not b.disabled:
			first_open = true
		if last_name != "" and b.text.find(last_name) >= 0:
			saw_end = true
		if roads <= Levels.count():
			var road_rules: Dictionary = Levels.level(roads)
			print("LEVEL ", b.disabled, " ", b.text.replace("\n", " / "), " +", float(road_rules["income"]))
	_show_characters()
	for _i in 4:
		await get_tree().process_frame
	var stage_count := 0
	var saw_groups := {"Ninja": false, "Human soldiers": false, "Monsters": false}
	var walk: Array = [self]
	while not walk.is_empty():
		var here: Node = walk.pop_back()
		if here is CharacterStage:
			stage_count += 1
		if here is Label:
			var heading := (here as Label).text
			if saw_groups.has(heading):
				saw_groups[heading] = true
		for child in here.get_children():
			walk.append(child)
	_open_character("berserker")
	for _i in 4:
		await get_tree().process_frame
	var bars := 0
	var saw_speed := false
	var saw_blood := false
	var saw_value := false
	var saw_damage := false
	var detail_walk: Array = [self]
	while not detail_walk.is_empty():
		var detail_here: Node = detail_walk.pop_back()
		if detail_here is StatBar:
			bars += 1
		if detail_here is Label:
			var line := (detail_here as Label).text
			if line == "Blood  600":
				saw_blood = true
			elif line == "Value  50":
				saw_value = true
			elif line == "Damage  80":
				saw_damage = true
			elif line.begins_with("Speed"):
				saw_speed = true
		for detail_child in detail_here.get_children():
			detail_walk.append(detail_child)
	var left_ok := _button_named(self, "<") != null
	var right_ok := _button_named(self, ">") != null
	var wearing_ok := _button_named(self, "Wearing this") != null
	_step_skin(1)
	for _i in 2:
		await get_tree().process_frame
	var shop_ok := _button_named(self, "In the shop") != null
	_step_character(1)
	for _i in 2:
		await get_tree().process_frame
	var next_name := false
	var name_walk: Array = [self]
	while not name_walk.is_empty():
		var name_here: Node = name_walk.pop_back()
		if name_here is Label and (name_here as Label).text == "Horse Rider":
			next_name = true
		for name_child in name_here.get_children():
			name_walk.append(name_child)
	var char_ok := stage_count == 39 and bool(saw_groups["Ninja"]) and bool(saw_groups["Human soldiers"]) and bool(saw_groups["Monsters"]) and bars == 4 and saw_blood and saw_value and saw_damage and saw_speed and left_ok and right_ok and wearing_ok and shop_ok and next_name
	print("CHAR page=", stage_count, " bars=", bars, " blood=", saw_blood, " value=", saw_value, " damage=", saw_damage, " speed=", saw_speed, " ninja=", saw_groups["Ninja"], " human=", saw_groups["Human soldiers"], " monsters=", saw_groups["Monsters"], " left=", left_ok, " right=", right_ok, " wearing=", wearing_ok, " shop=", shop_ok, " next=", next_name, " ok=", char_ok)
	_start_battle(["sword", "archer", "shield", "lancer", "berserker", "heal"], "layout", 1)
	for _i in 6:
		await get_tree().process_frame
	vp = get_viewport().get_visible_rect().size
	var battle := _battle_node()
	var board := _control_meta(self, "note_board")
	var road_top := vp.y * 0.34 - 16.0
	var road_floor := vp.y - 14.0 - sqrt(vp.x * vp.y / 20.0) - 20.0
	var board_rect := Rect2()
	var board_ok := false
	if board != null:
		board_rect = board.get_global_rect()
		board_ok = board_rect.position.y <= 30.0 and board_rect.end.y <= road_top and board_rect.size.x > vp.x * 0.7 and board_rect.size.y > 70.0
		print("BATTLE board=", board_rect, " road_top=", road_top, " ok=", board_ok)
	else:
		print("BATTLE board missing ok=false")
	var slots_ok := false
	if battle != null:
		var slots: Array = battle.get("slot_buttons")
		slots_ok = not slots.is_empty()
		for raw_slot in slots:
			var slot_btn: Button = raw_slot
			var slot_rect := slot_btn.get_global_rect()
			var slot_fit := slot_rect.position.y >= road_floor and slot_rect.position.y > vp.y * 0.55 and slot_rect.end.y <= vp.y + 1.0
			if board != null:
				slot_fit = slot_fit and slot_rect.position.y > board_rect.end.y
			if not slot_fit:
				slots_ok = false
			print("BATTLE slot=", slot_btn.text.replace("\n", " "), " ", slot_rect, " ok=", slot_fit)
	else:
		print("BATTLE missing")
	print("BATTLE slots=", slots_ok, " road_floor=", road_floor)
	if DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var hud_image := get_viewport().get_texture().get_image()
		var hud_path := ProjectSettings.globalize_path("res://shots/battle_hud.png")
		DirAccess.make_dir_recursive_absolute(hud_path.get_base_dir())
		print("HUD SHOT ", hud_path, " err=", hud_image.save_png(hud_path))
	var win := play_ok and quit_ok and duel_ok and invade_ok and invade_name == "Invasion" and how_ok and back_ok and roads == Levels.count() and first_open and saw_end and body_h > scroll_h and scroll_h > 40.0 and board_ok and slots_ok and names_ok and char_ok
	print("LAYOUT ", "OK" if win else "FAIL")
	get_tree().quit(0 if win else 1)


func _unlock_check() -> void:
	var first: Dictionary = Levels.level(1)
	var last: Dictionary = Levels.level(Levels.count())
	print("RULES ", float(first["income"]), " ", float(first["start"]), " ", float(last["income"]), " ", float(last["start"]), " ", float(last["oni_at"]), " ", bool(last["paired"]), " ", float(last["hp_mult"]))
	var before := unlocked
	note_clear(1)
	var after1 := unlocked
	note_clear(Levels.count())
	var after_last := unlocked
	note_clear(2)
	print("UNLOCK before=", before, " after1=", after1, " after_last=", after_last, " kept=", unlocked)
	var ok := after1 >= before and after1 >= mini(Levels.count(), maxi(before, 2)) and after_last == Levels.count() and unlocked == Levels.count()
	print("UNLOCK ", "OK" if ok else "FAIL")
	get_tree().quit(0 if ok else 1)


func _win_check() -> void:
	get_window().size = Vector2i(1280, 720)
	for _i in 2:
		await get_tree().process_frame
	unlocked = 5
	cleared = 4
	chosen_level = 5
	_mark_story(Story.intro_id(5))
	_mark_story(Story.intro_id(6))
	_start_battle(["sword", "archer", "shield", "lancer", "berserker", "heal"], "", 5)
	await get_tree().process_frame
	var battle := _battle_node()
	if battle == null:
		print("WIN FAIL no battle")
		get_tree().quit(1)
		return
	battle.call("on_gate_fallen", 1)
	var nxt: Button = null
	var win_wait := 0.0
	while win_wait < 5.5:
		await get_tree().process_frame
		win_wait += get_process_delta_time()
		nxt = _button_named(self, "Next level")
		if nxt != null:
			break
	var vp := get_viewport().get_visible_rect().size
	var onscreen := false
	if nxt != null:
		var rect := nxt.get_global_rect()
		onscreen = rect.position.y >= 0.0 and rect.end.y <= vp.y + 1.0 and rect.size.y > 20.0
		print("WIN next=", rect, " vp=", vp, " cleared=", cleared, " unlocked=", unlocked)
	var saved := cleared == 5 and unlocked == 6 and onscreen
	next_level()
	for _i in 3:
		await get_tree().process_frame
	var again := _battle_node()
	var moved_level := -1
	if again != null:
		moved_level = int(again.get("level_no"))
	var moved := moved_level == 6
	print("WIN moved=", moved, " level=", moved_level)
	show_title()
	for _i in 4:
		await get_tree().process_frame
	vp = get_viewport().get_visible_rect().size
	var title_btn := _button_named(self, "Next level · The ridge")
	var title_on := false
	if title_btn != null:
		var title_rect := title_btn.get_global_rect()
		title_on = title_rect.position.y >= 0.0 and title_rect.end.y <= vp.y + 1.0 and title_rect.size.y > 20.0
		print("TITLE next=", title_rect, " vp=", vp)
	var ok := saved and moved and title_on
	print("WIN ", "OK" if ok else "FAIL")
	get_tree().quit(0 if ok else 1)


func _battle_node() -> Node:
	for child in get_children():
		if child.get_script() == BattleScript:
			return child
	return null


func _find_scroll(node: Node) -> ScrollContainer:
	if node.is_queued_for_deletion():
		return null
	if node is ScrollContainer:
		return node as ScrollContainer
	for child in node.get_children():
		var found := _find_scroll(child)
		if found != null:
			return found
	return null


func _control_meta(node: Node, key: String) -> Control:
	if node is Control and (node as Control).has_meta(key):
		return node as Control
	for child in node.get_children():
		var found := _control_meta(child, key)
		if found != null:
			return found
	return null


func _button_named(node: Node, text: String) -> Button:
	if node is Button:
		var button := node as Button
		if button.text == text or str(button.get_meta("en", "")) == text:
			return button
	for child in node.get_children():
		var found := _button_named(child, text)
		if found != null:
			return found
	return null


func _collect_buttons(node: Node) -> Array:
	var found: Array = []
	if node is Button:
		found.append(node)
	for child in node.get_children():
		found.append_array(_collect_buttons(child))
	return found


func _duel_is_open() -> bool:
	return false


func _duel_gift_pending() -> bool:
	return duel_celebrate and not duel_celebrated and _duel_is_open()


func _begin_duel_gift(root: Node) -> void:
	if not _duel_gift_pending():
		return
	var button := _button_named(root, "1 vs 1")
	if button == null:
		return
	var gift: DuelGift = DuelGift.new()
	gift.host_button = button
	gift.done.connect(_finish_duel_gift, CONNECT_ONE_SHOT)
	gift.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	gift.mouse_filter = Control.MOUSE_FILTER_STOP
	gift.z_index = 40
	root.add_child(gift)
	var host := root as Control
	if gift.size.x < 20.0 and host.size.x > 20.0:
		gift.position = Vector2.ZERO
		gift.size = host.size


func _finish_duel_gift() -> void:
	duel_celebrate = false
	duel_celebrated = true
	_save_progress()


func _reveal_duel_button(button: Button) -> void:
	if button == null or not is_instance_valid(button):
		return
	button.set("locked", false)
	button.modulate = Color.WHITE
	if button.has_meta("duel_locked"):
		button.remove_meta("duel_locked")
	UiSkin.apply(button, Color("7d9a6a"), 22, Color("f3e6c8"))
	button.queue_redraw()


func _duel_button() -> Button:
	var button := LockButton.new()
	button.text = Tr.t("1 vs 1")
	button.set_meta("en", "1 vs 1")
	button.locked = true
	button.future = true
	button.custom_minimum_size = Vector2(0, 96)
	button.focus_mode = Control.FOCUS_NONE
	button.set_meta("duel_locked", true)
	button.add_theme_color_override("font_color", Color(0, 0, 0, 0))
	button.add_theme_color_override("font_hover_color", Color(0, 0, 0, 0))
	button.add_theme_color_override("font_pressed_color", Color(0, 0, 0, 0))
	button.add_theme_color_override("font_focus_color", Color(0, 0, 0, 0))
	UiSkin.apply(button, Color("d9d0c3"), 16, Color(0, 0, 0, 0))
	button.pressed.connect(func() -> void:
		Sfx.play("click", 1.0, -6.0)
	)
	return button


func _menu_button(text: String, color: Color, action: Callable, wide: float = 280.0, font_px: int = 22) -> Button:
	var button := Button.new()
	button.text = Tr.t(text)
	button.set_meta("en", text)
	if text == "Back":
		button.custom_minimum_size = Vector2(maxf(wide, 240.0), 58.0)
		UiSkin.apply_cloud(button)
	else:
		button.custom_minimum_size = Vector2(wide, 48)
		var lum := color.r * 0.3 + color.g * 0.59 + color.b * 0.11
		UiSkin.apply(button, color, font_px, Color("1c140e") if lum > 0.62 else Color("f3e6c8"))
	button.pressed.connect(func() -> void:
		Sfx.play("click", 1.0, -6.0)
		action.call()
	)
	return button


func _solid_disabled(button: Button, bg: Color, ink: Color) -> void:
	button.add_theme_stylebox_override("disabled", UiSkin.panel(bg, bg.darkened(0.12), 18, 3))
	button.add_theme_color_override("font_disabled_color", ink)


func _armory_blank() -> bool:
	return Armory.pack_weapons(weapons) == ""


func _store_armory_ledger() -> void:
	if _armory_blank():
		return
	var cfg := ConfigFile.new()
	cfg.set_value("armory", "weapons", Armory.pack_weapons(weapons))
	cfg.set_value("armory", "worn", Armory.pack_worn(worn_slots))
	cfg.set_value("armory", "absorber", _pack_absorber())
	cfg.set_value("armory", "legend", legend_bank)
	cfg.set_value("armory", "pity", Armory.pack_pity(pity_a, pity_s))
	cfg.set_value("armory", "roads", Armory.pack_roads(road_paid))
	cfg.set_value("armory", "last_pull", last_pull)
	cfg.save(ARMORY_PATH)


func _lift_armory_ledger() -> bool:
	if not _armory_blank():
		return false
	var cfg := ConfigFile.new()
	if cfg.load(ARMORY_PATH) != OK:
		return false
	var packed := str(cfg.get_value("armory", "weapons", ""))
	if packed == "":
		return false
	_apply_armory_pack(
		packed,
		str(cfg.get_value("armory", "worn", "")),
		str(cfg.get_value("armory", "absorber", "")),
		int(cfg.get_value("armory", "legend", 0)),
		str(cfg.get_value("armory", "pity", "")),
		str(cfg.get_value("armory", "roads", "")),
		str(cfg.get_value("armory", "last_pull", ""))
	)
	return not _armory_blank()


func _blank_armory() -> void:
	weapons = Armory.empty_state()
	worn_slots = [{}, {}]
	absorber_level = 0
	absorber_bank = 0
	legend_bank = 0
	pity_a = {"weapon": 0, "skin": 0, "character": 0}
	pity_s = {"weapon": 0, "skin": 0, "character": 0}
	road_paid = {}
	last_pull = ""
	draw_error = ""


func _ensure_armory() -> void:
	if weapons.is_empty():
		weapons = Armory.empty_state()
	while worn_slots.size() < 2:
		worn_slots.append({})


func _pack_absorber() -> String:
	return "%d,%d" % [absorber_level, absorber_bank]


func _apply_armory_pack(weapons_text: String, worn_text: String, absorber_text: String, legend_value: int, pity_text: String, roads_text: String, pull_text: String) -> void:
	weapons = Armory.unpack_weapons(weapons_text)
	worn_slots = Armory.unpack_worn(worn_text, weapons)
	absorber_level = 0
	absorber_bank = 0
	var bits: PackedStringArray = absorber_text.split(",", false)
	if bits.size() >= 2:
		absorber_level = clampi(int(bits[0]), 0, 10)
		absorber_bank = maxi(0, int(bits[1]))
	legend_bank = maxi(0, legend_value)
	var pity: Dictionary = Armory.unpack_pity(pity_text)
	pity_a = pity["a"]
	pity_s = pity["s"]
	road_paid = Armory.unpack_roads(roads_text)
	last_pull = pull_text


func _merge_armory(data: Dictionary) -> void:
	_ensure_armory()
	if data.has("weapons") or data.has("worn"):
		weapons = Armory.merge_weapons(weapons, str(data.get("weapons", "")))
		worn_slots = Armory.merge_worn(worn_slots, str(data.get("worn", "")), weapons)
	if data.has("absorber"):
		var bits: PackedStringArray = str(data.get("absorber", "")).split(",", false)
		if bits.size() >= 2:
			absorber_level = maxi(absorber_level, clampi(int(bits[0]), 0, 10))
			absorber_bank = maxi(absorber_bank, maxi(0, int(bits[1])))
	if data.has("legend"):
		legend_bank = maxi(legend_bank, maxi(0, _whole(data.get("legend", 0), 0)))
	if data.has("pity"):
		var merged: Dictionary = Armory.merge_pity(pity_a, pity_s, str(data.get("pity", "")))
		pity_a = merged["a"]
		pity_s = merged["s"]
	if data.has("roads"):
		road_paid = Armory.merge_roads(road_paid, str(data.get("roads", "")))
	if last_pull == "" and str(data.get("last_pull", "")) != "":
		last_pull = str(data.get("last_pull", ""))


func _add_coins(amount: int) -> void:
	coins = mini(Armory.COIN_CAP, coins + maxi(0, amount))


func _add_shards(id: String, bank: String, count: int) -> void:
	_ensure_armory()
	if count <= 0 or not weapons.has(id) or Armory.coming_later(id):
		return
	if bank != "low" and bank != "mid" and bank != "high":
		return
	var row: Dictionary = weapons[id]
	row[bank] = int(row.get(bank, 0)) + count
	weapons[id] = row


func _fancy_worn() -> String:
	for dress in Armory.fancy_dresses():
		if bool(sheet_worn.get("hero_" + str(dress), false)):
			return str(dress)
	return ""


func _arm_battle(battle) -> void:
	_ensure_armory()
	var skills: Array = []
	var power: Dictionary = {}
	var gear_slots: Array = [{}, {}]
	var i := 0
	while i < worn_slots.size() and i < 2:
		var slot: Dictionary = worn_slots[i]
		var id := str(slot.get("id", ""))
		var skill := str(slot.get("skill", ""))
		if id != "":
			var level := int(weapons.get(id, {}).get("level", 1))
			var factor := Armory.level_factor(maxi(1, level))
			gear_slots[i] = {
				"id": id,
				"family": Armory.family_of(id),
				"element": Armory.element_of_weapon(id),
				"factor": factor,
			}
			if skill != "":
				skills.append(skill)
				power[skill] = factor
		i += 1
	battle.worn_skills = skills
	battle.weapon_power = power
	battle.gear = gear_slots
	battle.hand_slot = 0
	battle.sync_hand()
	battle.bright_power = Armory.level_factor(maxi(1, absorber_level)) if absorber_level >= 1 else 1.0
	battle.absorber_open = absorber_level >= 1


func _held_weapons() -> Array:
	var list: Array = []
	var seat := "hand"
	for slot in worn_slots:
		var id := str(slot.get("id", ""))
		if id == "":
			continue
		list.append({
			"family": Armory.family_of(id),
			"element": Armory.element_of_weapon(id),
			"seat": seat,
		})
		seat = "back"
	return list


func _raise_absorber() -> void:
	if absorber_level >= 10:
		return
	var cost := Armory.step_cost(absorber_level)
	if absorber_bank < cost:
		return
	absorber_bank -= cost
	absorber_level += 1
	_save_progress()
	_show_character()


func _show_weapon() -> void:
	_ensure_armory()
	screen = "weapon"
	var box := _open_page("Weapon & loadout")
	var lead := UiSkin.label("Choose your hero skin and equip two weapons. Each weapon gives one unique skill.", 16, Color("5c4636"))
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	lead.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(lead)
	var split := HBoxContainer.new()
	split.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	split.size_flags_vertical = Control.SIZE_EXPAND_FILL
	split.add_theme_constant_override("separation", 14)
	box.add_child(split)
	split.add_child(_weapon_side())
	split.add_child(_weapon_rack())
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 8)
	box.add_child(foot)
	var left_pad := Control.new()
	left_pad.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(left_pad)
	foot.add_child(_menu_button("Back", Color("f6c445"), _show_menu, 220, 20))
	var purse_box := HBoxContainer.new()
	purse_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	purse_box.alignment = BoxContainer.ALIGNMENT_END
	var purse := UiSkin.label("", 16, Color("6b5344"))
	purse.text = "◆  %d     %s  %d" % [diamonds, Tr.t("Coins"), coins]
	purse.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	purse_box.add_child(purse)
	foot.add_child(purse_box)


func _hero_preview() -> Control:
	var stage := CharacterStage.new()
	stage.kind = "hero"
	stage.motion = false
	var fancy := _fancy_worn()
	if fancy != "":
		stage.dress = fancy
	elif bool(sheet_worn.get("hero_nc", false)):
		stage.dress = "night"
	elif bool(sheet_worn.get("hero_school", false)):
		stage.dress = "school"
		stage.sheet = false
	elif bool(sheet_worn.get("hero", false)):
		stage.sheet = true
	stage.held = _held_weapons()
	stage.motion = stage.dress == "" and not stage.sheet
	return _preview_well(stage, 220, 160)


func _hero_skin_rows() -> Array:
	var rows: Array = [{"key": "", "label": "Nothing", "owned": true}]
	var normals: Array = [
		{"key": "hero", "label": "New skin", "owned": bool(sheet_owned.get("hero", false))},
		{"key": "hero_school", "label": "School uniform", "owned": bool(sheet_owned.get("hero_school", false))},
		{"key": "hero_nc", "label": "Night coat", "owned": bool(sheet_owned.get("hero_nc", false))},
	]
	for row in normals:
		rows.append(row)
	for key in Armory.BEAUTY_SKINS:
		if bool(sheet_owned.get(str(key), false)):
			rows.append({"key": str(key), "label": Armory.skin_label(str(key)), "owned": true})
	for key in Armory.LEGEND_SKINS:
		if bool(sheet_owned.get(str(key), false)):
			rows.append({"key": str(key), "label": Armory.skin_label(str(key)), "owned": true})
	return rows


func _hero_skin_on(key: String) -> bool:
	if key == "":
		return not bool(sheet_worn.get("hero", false)) and not bool(sheet_worn.get("hero_school", false)) and not bool(sheet_worn.get("hero_nc", false)) and _fancy_worn() == ""
	return bool(sheet_worn.get(key, false))


func _wear_hero_skin(key: String) -> void:
	if key == "":
		_commit_wear("hero", false, "")
	elif key == "hero":
		_commit_wear("hero", true, "")
	elif key == "hero_school":
		_commit_wear("hero", false, "school")
	elif key == "hero_nc":
		_commit_wear("hero", false, "night")
	else:
		var dress := Armory.dress_of_key(key)
		if dress == "":
			return
		_commit_wear("hero", false, dress)
	_show_weapon()


func _weapon_side() -> Control:
	var scroll := _vscroll()
	scroll.custom_minimum_size = Vector2(448, 0)
	scroll.size_flags_horizontal = Control.SIZE_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.custom_minimum_size = Vector2(380, 0)
	column.add_theme_constant_override("separation", 10)
	scroll.add_child(column)
	column.add_child(_section_label("Hero preview"))
	var well := _hero_preview()
	well.custom_minimum_size = Vector2(428, 196)
	well.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_child(well)
	column.add_child(_skin_panel())
	column.add_child(_slots_panel())
	return scroll


func _section_label(text: String) -> Label:
	var lab := UiSkin.label(text, 15, Color("6b5344"))
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return lab


func _loadout_panel(bg: Color, border: Color, width: int = 2) -> PanelContainer:
	var panel := PanelContainer.new()
	var box := UiSkin.panel(bg, border, 14, width)
	box.content_margin_left = 10
	box.content_margin_right = 10
	box.content_margin_top = 8
	box.content_margin_bottom = 8
	panel.add_theme_stylebox_override("panel", box)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return panel


func _pill(text: String, bg: Color, ink: Color) -> PanelContainer:
	var pill := PanelContainer.new()
	var box := UiSkin.panel(bg, bg, 8, 0)
	box.content_margin_left = 8
	box.content_margin_right = 8
	box.content_margin_top = 2
	box.content_margin_bottom = 2
	pill.add_theme_stylebox_override("panel", box)
	pill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var lab := UiSkin.label(text, 13, ink)
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pill.add_child(lab)
	return pill


func _skin_panel() -> PanelContainer:
	var panel := _loadout_panel(Color("fbf6ea"), Color("e6d3a8"))
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	panel.add_child(column)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 8)
	column.add_child(head)
	head.add_child(_section_label("Hero skin"))
	var wearing_name := "Nothing"
	for raw_skin in _hero_skin_rows():
		var skin: Dictionary = raw_skin
		if _hero_skin_on(str(skin.get("key", ""))):
			wearing_name = str(skin.get("label", ""))
			break
	var name := UiSkin.label(wearing_name, 16, Color("1c140e"))
	name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(name)
	head.add_child(_pill("Equipped", Color("3e9a4a"), Color("fff8ea")))
	var flow := HFlowContainer.new()
	flow.add_theme_constant_override("h_separation", 12)
	flow.add_theme_constant_override("v_separation", 4)
	column.add_child(flow)
	for raw_skin in _hero_skin_rows():
		var skin: Dictionary = raw_skin
		var key := str(skin.get("key", ""))
		var chip := SkinChip.new()
		chip.title = str(skin.get("label", ""))
		chip.on = _hero_skin_on(key)
		var owned := bool(skin.get("owned", false))
		chip.disabled = not owned
		if owned:
			chip.pressed.connect(_wear_hero_skin.bind(key))
		flow.add_child(chip)
	return panel


func _slots_panel() -> PanelContainer:
	var panel := _loadout_panel(Color("fbf6ea"), Color("e6d3a8"))
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8)
	panel.add_child(column)
	column.add_child(_section_label("Equipped weapons"))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	column.add_child(row)
	row.add_child(_slot_card(0))
	row.add_child(_slot_card(1))
	return panel


func _slot_card(index: int) -> PanelContainer:
	var focused := weapon_focus == index
	var border := Color("e2b034") if focused else Color("e6d3a8")
	var panel := _loadout_panel(Color("fffdf8"), border, 3 if focused else 2)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 4)
	panel.add_child(column)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 6)
	column.add_child(head)
	var title := "Primary" if index == 0 else "Secondary"
	var lab := UiSkin.label(title, 14, Color("6b5344"))
	lab.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lab.mouse_filter = Control.MOUSE_FILTER_IGNORE
	head.add_child(lab)
	var slot: Dictionary = worn_slots[index]
	var id := str(slot.get("id", ""))
	var action := "Equip" if id == "" else "Change"
	var act := _menu_button(action, Color("f0b429") if focused else Color("f3e6c8"), _focus_slot.bind(index), 96, 14)
	act.custom_minimum_size = Vector2(96, 32)
	head.add_child(act)
	if id == "":
		var empty := UiSkin.label("Empty slot", 16, Color("8a8175"))
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		column.add_child(empty)
	else:
		var weapon := UiSkin.label(Armory.weapon_name(id), 16, Color("1c140e"))
		weapon.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		column.add_child(weapon)
		var skill := UiSkin.label("", 14, Color("5c4636"))
		skill.text = Tr.t("Skill") + "  " + Tr.t(Armory.skill_name(str(slot.get("skill", ""))))
		skill.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		column.add_child(skill)
	if focused and id != "":
		var other: Dictionary = worn_slots[1 - index]
		for raw_skill in Armory.skills_of(id):
			var skill_id := str(raw_skill)
			var chosen := str(slot.get("skill", "")) == skill_id
			var blocked := str(other.get("skill", "")) == skill_id
			var skill_btn := _menu_button(Armory.skill_name(skill_id), Armory.tint(Armory.element_of(skill_id)), _wear_skill.bind(skill_id), 140, 14)
			skill_btn.custom_minimum_size = Vector2(0, 34)
			skill_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			skill_btn.disabled = chosen or blocked
			column.add_child(skill_btn)
		var clear := _menu_button("Clear", Color("f3e6c8"), _clear_slot.bind(index), 120, 14)
		clear.custom_minimum_size = Vector2(0, 32)
		clear.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		column.add_child(clear)
	return panel


func _weapon_rack() -> Control:
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 6)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	column.add_child(head)
	head.add_child(UiSkin.label("Weapons", 18, Color("1c140e")))
	var rule := UiSkin.label("Levels 9 and 10 spend Level 8 collections.", 13, Color("8a5a32"))
	rule.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rule.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	rule.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	head.add_child(rule)
	var scroll := _vscroll()
	column.add_child(scroll)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	scroll.add_child(grid)
	var owned_ids: Array[String] = []
	var locked_ids: Array[String] = []
	for raw_id in Armory.weapon_ids():
		var listed := str(raw_id)
		if int(weapons.get(listed, {}).get("level", 0)) >= 1:
			owned_ids.append(listed)
		else:
			locked_ids.append(listed)
	var ordered: Array[String] = []
	ordered.append_array(owned_ids)
	ordered.append_array(locked_ids)
	for raw_id in ordered:
		grid.add_child(_weapon_cell(str(raw_id)))
	return column


func _weapon_cell(id: String) -> Control:
	var row: Dictionary = weapons.get(id, {})
	var level := int(row.get("level", 0))
	var shell := _loadout_panel(Color("fffaf1"), Color("e6d3a8"))
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	shell.add_child(column)
	var later := Armory.coming_later(id)
	var worn_here := not later and (str(worn_slots[0].get("id", "")) == id or str(worn_slots[1].get("id", "")) == id)
	var card := WeaponShow.new()
	card.family = Armory.family_of(id)
	card.element = Armory.element_of_weapon(id)
	card.caption = Armory.weapon_name(id)
	card.level = 0 if later else level
	card.marked = worn_here
	card.locked = later or level < 1
	card.future = later
	var shown := ""
	if str(worn_slots[0].get("id", "")) == id:
		shown = str(worn_slots[0].get("skill", ""))
	elif str(worn_slots[1].get("id", "")) == id:
		shown = str(worn_slots[1].get("skill", ""))
	if shown == "":
		var skills: Array = Armory.skills_of(id)
		if not skills.is_empty():
			shown = str(skills[0])
	if later:
		card.skill_line = Tr.t("This will appear in the future.")
	elif shown != "":
		card.skill_line = Tr.t("Skill") + "  " + Tr.t(Armory.skill_name(shown))
	card.custom_minimum_size = Vector2(0, 168.0 if later else 148.0)
	card.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var cloth := Color("d7ebf6") if level >= 1 else Color("e4ddd2")
	card.ink = Color("1c140e")
	UiSkin.apply(card, cloth, 14, card.ink)
	if not later and level >= 1:
		card.pressed.connect(_wear_weapon.bind(id))
	column.add_child(card)
	if later:
		return shell
	var banks := HBoxContainer.new()
	banks.alignment = BoxContainer.ALIGNMENT_CENTER
	banks.add_theme_constant_override("separation", 8)
	column.add_child(banks)
	var bank_order: Array[String] = ["low", "mid", "high"]
	for bank in bank_order:
		var chip := UiSkin.label("", 12, Color("5c4636"))
		var have := int(row.get(bank, 0))
		var paying := Armory.can_raise(level) and Armory.step_bank(level) == bank
		if paying:
			chip.text = "%s %d/%d" % [Tr.t(Armory.bank_label(bank)), have, Armory.step_cost(level)]
		else:
			chip.text = "%s %d" % [Tr.t(Armory.bank_label(bank)), have]
		banks.add_child(chip)
	if Armory.can_raise(level):
		var raise_name := "Unlock" if level < 1 else "Raise"
		var cost := Armory.step_cost(level)
		var held := int(row.get(Armory.step_bank(level), 0))
		var raise_btn := _menu_button(raise_name, Color("f0b429"), _raise_weapon.bind(id), 160, 15)
		raise_btn.custom_minimum_size = Vector2(0, 36)
		raise_btn.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		raise_btn.disabled = held < cost
		column.add_child(raise_btn)
	return shell


func _focus_slot(index: int) -> void:
	weapon_focus = index
	_show_weapon()


func _wear_weapon(id: String) -> void:
	_ensure_armory()
	if Armory.coming_later(id) or int(weapons.get(id, {}).get("level", 0)) < 1:
		return
	var other: Dictionary = worn_slots[1 - weapon_focus]
	if str(other.get("id", "")) == id:
		return
	var taken := str(other.get("skill", ""))
	var skill := ""
	for raw in Armory.skills_of(id):
		if str(raw) != taken:
			skill = str(raw)
			break
	if skill == "":
		return
	worn_slots[weapon_focus] = {"id": id, "skill": skill}
	_save_progress()
	_show_weapon()


func _wear_skill(skill: String) -> void:
	var slot: Dictionary = worn_slots[weapon_focus]
	var id := str(slot.get("id", ""))
	if id == "" or not (skill in Armory.skills_of(id)):
		return
	var other: Dictionary = worn_slots[1 - weapon_focus]
	if str(other.get("skill", "")) == skill:
		return
	slot["skill"] = skill
	worn_slots[weapon_focus] = slot
	_save_progress()
	_show_weapon()


func _clear_slot(index: int) -> void:
	if index < 0 or index >= worn_slots.size():
		return
	worn_slots[index] = {}
	_save_progress()
	_show_weapon()


func _raise_weapon(id: String) -> void:
	_ensure_armory()
	if Armory.coming_later(id):
		return
	var row: Dictionary = weapons.get(id, {})
	var level := int(row.get("level", 0))
	if not Armory.can_raise(level):
		return
	var bank := Armory.step_bank(level)
	var cost := Armory.step_cost(level)
	if int(row.get(bank, 0)) < cost:
		return
	row[bank] = int(row.get(bank, 0)) - cost
	row["level"] = level + 1
	weapons[id] = row
	_save_progress()
	_show_weapon()


func _show_draw() -> void:
	_ensure_armory()
	screen = "draw"
	_clear_screens()
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(root)
	var night := ColorRect.new()
	night.set_anchors_preset(Control.PRESET_FULL_RECT)
	night.color = Color("120c1c")
	night.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(night)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_bottom", 12)
	root.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8)
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.size_flags_vertical = Control.SIZE_EXPAND_FILL
	margin.add_child(column)
	column.add_child(_draw_top())
	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 10)
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	column.add_child(body)
	body.add_child(_draw_rail())
	body.add_child(_draw_center())
	body.add_child(_draw_bands())
	column.add_child(_draw_bottom())


func _draw_top() -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	var title := UiSkin.label("Lucky draw", 28, Color("f2c14e"))
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(title)
	var purse := UiSkin.label("◆  %d" % diamonds, 20, Color("f6e2a8"))
	row.add_child(purse)
	var coins_line := UiSkin.label(Tr.t("Coins") + "  %d" % coins, 18, Color("e6c36a"))
	row.add_child(coins_line)
	return row


func _draw_rail() -> Control:
	var rail := VBoxContainer.new()
	rail.custom_minimum_size = Vector2(168, 0)
	rail.add_theme_constant_override("separation", 8)
	rail.size_flags_vertical = Control.SIZE_EXPAND_FILL
	rail.add_child(_draw_tab("weapon", "Weapon draw"))
	rail.add_child(_draw_tab("skin", "Skin draw"))
	rail.add_child(_draw_tab("character", "Character draw"))
	return rail


func _draw_center() -> Control:
	var frame := Control.new()
	frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	frame.size_flags_vertical = Control.SIZE_EXPAND_FILL
	frame.custom_minimum_size = Vector2(420, 280)
	if draw_sheet == "":
		var stage := DrawStage.new()
		stage.kind = draw_kind
		stage.set_anchors_preset(Control.PRESET_FULL_RECT)
		stage.mouse_filter = Control.MOUSE_FILTER_IGNORE
		frame.add_child(stage)
		var peek := _menu_button("Tap to see the prizes", Color("e6c36a"), _open_prizes.bind("all"), 240, 14)
		peek.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		peek.offset_left = -252.0
		peek.offset_top = 10.0
		peek.offset_right = -12.0
		peek.offset_bottom = 58.0
		frame.add_child(peek)
		return frame
	var sheet := PanelContainer.new()
	sheet.set_anchors_preset(Control.PRESET_FULL_RECT)
	sheet.add_theme_stylebox_override("panel", UiSkin.panel(Color("1c1428"), Color("e6c36a"), 16, 3))
	frame.add_child(sheet)
	var inner := VBoxContainer.new()
	inner.add_theme_constant_override("separation", 6)
	sheet.add_child(inner)
	var head := HBoxContainer.new()
	var heading := UiSkin.label("Prizes", 22, Color("f2c14e"))
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(heading)
	head.add_child(_menu_button("Back to the picture", Color("f3e6c8"), _open_prizes.bind(""), 220, 14))
	inner.add_child(head)
	var scroll := _vscroll()
	inner.add_child(scroll)
	var list := VBoxContainer.new()
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	list.add_theme_constant_override("separation", 6)
	scroll.add_child(list)
	var bands: Array = ["s", "a", "b"]
	if draw_sheet != "all":
		bands = [draw_sheet]
	for raw in bands:
		var band := str(raw)
		var name := "Band S" if band == "s" else ("Band A" if band == "a" else "Band B")
		list.add_child(UiSkin.label(name, 20, Color("f2c14e")))
		for line in Armory.prize_lines(draw_kind, band):
			var row := UiSkin.label(str(line), 16, Color("f3e6c8"))
			row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			list.add_child(row)
	var note := UiSkin.label("A skin you already own pays 5000 coins.", 15, Color("e6c36a"))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	list.add_child(note)
	return frame


func _draw_bands() -> Control:
	var rail := VBoxContainer.new()
	rail.custom_minimum_size = Vector2(188, 0)
	rail.add_theme_constant_override("separation", 8)
	rail.size_flags_vertical = Control.SIZE_EXPAND_FILL
	rail.add_child(_band_card("s"))
	rail.add_child(_band_card("a"))
	rail.add_child(_band_card("b"))
	return rail


func _band_card(band: String) -> Control:
	var card := PrizeCard.new()
	card.band = band
	card.kind = draw_kind
	card.custom_minimum_size = Vector2(180, 96)
	card.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var cloth := Color("e6c36a") if band == "s" else (Color("7a4a9a") if band == "a" else Color("2f6f9f"))
	var ink := Color("1c140e") if band == "s" else Color("f3e6c8")
	UiSkin.apply(card, cloth, 16, ink)
	card.ink = ink
	if draw_sheet == band:
		card.marked = true
	card.pressed.connect(_open_prizes.bind(band))
	return card


func _draw_bottom() -> Control:
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 4)
	var toward_a := int(pity_a.get(draw_kind, 0))
	var toward_s := int(pity_s.get(draw_kind, 0))
	var pity := UiSkin.label(Tr.t("Pity toward A") + "  %d / 19    " % toward_a + Tr.t("Pity toward S") + "  %d / 49" % toward_s, 15, Color("f6e2a8"))
	pity.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(pity)
	var last := _describe_pull(last_pull)
	if last != "":
		var last_label := UiSkin.label(Tr.t("Last pull") + "  " + last, 15, Color("f3e6c8"))
		last_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		last_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		column.add_child(last_label)
	if draw_kind == "character":
		var missing := UiSkin.label("The legend soldier is not in the clan yet.", 14, Color("e6c36a"))
		missing.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		column.add_child(missing)
	if draw_error != "":
		var err := UiSkin.label(draw_error, 15, Color("ffb4a8"))
		err.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		column.add_child(err)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 16)
	var once := _menu_button("Draw", Color("3a6ea5"), _pull_times.bind(1), 200, 18)
	once.text = Tr.t("Draw") + "  ◆ 200"
	once.disabled = diamonds < Armory.DRAW_COST
	row.add_child(once)
	var five := _menu_button("Draw 5", Color("c47a2a"), _pull_times.bind(5), 200, 18)
	five.text = Tr.t("Draw 5") + "  ◆ 1000"
	five.disabled = diamonds < Armory.DRAW_COST * 5
	row.add_child(five)
	var ten := _menu_button("Draw 10", Color("b4233a"), _pull_times.bind(10), 210, 18)
	ten.text = Tr.t("Draw 10") + "  ◆ 2000"
	ten.disabled = diamonds < Armory.DRAW_COST * 10
	row.add_child(ten)
	var back := _menu_button("Back", Color("f3e6c8"), _show_menu, 140, 18)
	row.add_child(back)
	column.add_child(row)
	return column


func _draw_tab(kind: String, label: String) -> Button:
	var on := draw_kind == kind
	var btn := _menu_button(label, Color("e6c36a") if on else Color("241833"), _pick_draw.bind(kind), 160, 16)
	btn.size_flags_vertical = Control.SIZE_EXPAND_FILL
	btn.custom_minimum_size = Vector2(160, 72)
	if not on:
		btn.add_theme_color_override("font_color", Color("f3e6c8"))
		btn.add_theme_color_override("font_hover_color", Color("f3e6c8"))
		btn.add_theme_color_override("font_pressed_color", Color("f3e6c8"))
	return btn


func _pick_draw(kind: String) -> void:
	draw_kind = kind
	draw_error = ""
	draw_sheet = ""
	_show_draw()


func _open_prizes(band: String) -> void:
	draw_sheet = band
	_show_draw()


func _pull() -> void:
	_pull_times(1)


func _pull_times(times: int) -> void:
	_ensure_armory()
	var cost := Armory.DRAW_COST * times
	if diamonds < cost:
		draw_error = "Not enough diamonds."
		_show_draw()
		return
	var won: Array = []
	var n := 0
	while n < times:
		diamonds -= Armory.DRAW_COST
		var rolled: Dictionary = Armory.roll(draw_kind, int(pity_a.get(draw_kind, 0)), int(pity_s.get(draw_kind, 0)))
		pity_a[draw_kind] = int(rolled.get("a", 0))
		pity_s[draw_kind] = int(rolled.get("s", 0))
		var prize: Dictionary = rolled.get("prize", {})
		last_pull = _grant_prize(prize)
		won.append({"band": str(rolled.get("band", "b")), "text": _describe_pull(last_pull)})
		n += 1
	draw_error = ""
	reveal_queue = won
	_save_progress()
	_show_draw()
	_play_reveal()


func _play_reveal() -> void:
	if reveal_queue.is_empty():
		return
	var old := get_node_or_null("PrizeRevealHost")
	if old != null:
		old.free()
	var host := CanvasLayer.new()
	host.name = "PrizeRevealHost"
	host.layer = 40
	var layer := PrizeReveal.new()
	layer.prizes = reveal_queue.duplicate(true)
	reveal_queue.clear()
	layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.offset_left = 0.0
	layer.offset_top = 0.0
	layer.offset_right = 0.0
	layer.offset_bottom = 0.0
	layer.mouse_filter = Control.MOUSE_FILTER_STOP
	host.add_child(layer)
	add_child(host)
	layer.finished.connect(_drop_reveal.bind(host))


func _drop_reveal(host: Node) -> void:
	if is_instance_valid(host):
		host.queue_free()


func _grant_prize(prize: Dictionary) -> String:
	var kind := str(prize.get("kind", ""))
	if kind == "coins":
		var amount := int(prize.get("amount", 0))
		_add_coins(amount)
		return "coins:%d" % amount
	if kind == "shards":
		var id := str(prize.get("id", ""))
		var bank := str(prize.get("bank", "low"))
		var count := int(prize.get("count", 0))
		_add_shards(id, bank, count)
		return "shards:%s:%s:%d" % [id, bank, count]
	if kind == "skin":
		var key := str(prize.get("key", ""))
		if key == "":
			return ""
		if bool(sheet_owned.get(key, false)):
			_add_coins(Armory.DUPLICATE_COINS)
			return "dup:%s" % key
		sheet_owned[key] = true
		_apply_skins()
		return "skin:%s" % key
	if kind == "absorber":
		absorber_bank += int(prize.get("count", 0))
		return "absorber:%d" % int(prize.get("count", 0))
	if kind == "legend":
		legend_bank += int(prize.get("count", 0))
		return "legend:%d" % int(prize.get("count", 0))
	return ""


func _describe_pull(code: String) -> String:
	if code == "":
		return ""
	var bits: PackedStringArray = code.split(":")
	var kind := str(bits[0]) if bits.size() > 0 else ""
	if kind == "coins" and bits.size() > 1:
		return "%s  %s" % [str(bits[1]), Tr.t("Coins")]
	if kind == "dup":
		return Tr.t("You already own that skin. 5000 coins.")
	if kind == "shards" and bits.size() > 3:
		return "%s  %s %s" % [Tr.t(Armory.weapon_name(str(bits[1]))), Tr.t(Armory.bank_label(str(bits[2]))), str(bits[3])]
	if kind == "skin" and bits.size() > 1:
		return Tr.t(Armory.skin_label(str(bits[1])))
	if kind == "absorber" and bits.size() > 1:
		return Tr.t("Absorber collections") + "  " + str(bits[1])
	if kind == "legend" and bits.size() > 1:
		return Tr.t("Legend collections") + "  " + str(bits[1])
	return code


func _preview_well(stage: Control, wide: float, tall: float) -> StripeWell:
	var well := StripeWell.new()
	well.custom_minimum_size = Vector2(wide, tall)
	well.clip_contents = true
	stage.set_anchors_preset(Control.PRESET_FULL_RECT)
	stage.offset_left = 6.0
	stage.offset_top = 4.0
	stage.offset_right = -6.0
	stage.offset_bottom = -4.0
	well.add_child(stage)
	return well


class ResetPayButton:
	extends Button

	func _notification(what: int) -> void:
		if what != NOTIFICATION_SCROLL_BEGIN:
			return
		var host: Node = get_parent()
		while host != null:
			if host.has_method("_disarm_upgrade_reset") and not host.is_queued_for_deletion():
				host.call("_disarm_upgrade_reset")
				return
			host = host.get_parent()


class LockButton:
	extends Button

	var locked: bool = false
	var future: bool = false

	func _ready() -> void:
		resized.connect(queue_redraw)

	func _draw() -> void:
		if future:
			var font := ThemeDB.fallback_font
			var ink := Color("1c140e")
			var cx := 48.0
			var cy := size.y * 0.5
			draw_arc(Vector2(cx, cy - 18.0), 16.0, PI, TAU, 18, ink, 5.0, true)
			draw_rect(Rect2(cx - 20.0, cy - 8.0, 40.0, 32.0), ink, true)
			draw_circle(Vector2(cx, cy + 6.0), 3.6, Color("d9d0c3"))
			draw_string(font, Vector2(86.0, cy - 4.0), Tr.t("1 vs 1"), HORIZONTAL_ALIGNMENT_LEFT, size.x - 104.0, 22, ink)
			draw_string(font, Vector2(86.0, cy + 20.0), Tr.t("This will appear in the future."), HORIZONTAL_ALIGNMENT_LEFT, size.x - 104.0, 15, Color("5c4636"))
			return
		if not locked:
			return
		var ink := Color("1c140e")
		var cx := size.x - 36.0
		var cy := size.y * 0.5 + 3.0
		draw_arc(Vector2(cx, cy - 6.0), 7.0, PI, TAU, 14, ink, 3.0, true)
		draw_rect(Rect2(cx - 9.0, cy - 2.0, 18.0, 14.0), ink, true)
		draw_circle(Vector2(cx, cy + 4.0), 2.0, Color("d9d0c3"))


class StatBar:
	extends Control

	var ratio: float = 0.0
	var ink: Color = Color("c44536")

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		resized.connect(queue_redraw)

	func _draw() -> void:
		draw_rect(Rect2(0, 2, size.x, 10), Color(0.12, 0.08, 0.06, 0.35))
		var wide: float = size.x * clampf(ratio, 0.0, 1.0)
		if wide > 0.5:
			draw_rect(Rect2(0, 2, wide, 10), ink)


class PrizeReveal:
	extends Control

	signal finished

	var prizes: Array = []
	var clock: float = 0.0
	var closed: bool = false
	var sounded: bool = false

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		offset_left = 0.0
		offset_top = 0.0
		offset_right = 0.0
		offset_bottom = 0.0
		mouse_filter = Control.MOUSE_FILTER_STOP
		resized.connect(queue_redraw)
		_fit()

	func _fit() -> void:
		var view := get_viewport_rect().size
		if view.x < 8.0 or view.y < 8.0:
			return
		if size.x < view.x * 0.9 or size.y < view.y * 0.9:
			set_anchors_preset(Control.PRESET_FULL_RECT)
			offset_left = 0.0
			offset_top = 0.0
			offset_right = 0.0
			offset_bottom = 0.0
			position = Vector2.ZERO
			size = view

	func _gui_input(event: InputEvent) -> void:
		var pressed := false
		if event is InputEventMouseButton:
			var click := event as InputEventMouseButton
			pressed = click.pressed and click.button_index == MOUSE_BUTTON_LEFT
		elif event is InputEventScreenTouch:
			var touch := event as InputEventScreenTouch
			pressed = touch.pressed
		if pressed and clock > 1.05:
			_finish()
			accept_event()

	func _process(delta: float) -> void:
		if closed:
			return
		_fit()
		clock += delta
		if not sounded and clock >= 0.48:
			sounded = true
			var best := _best_band()
			if best == "s":
				Sfx.play("win", 1.0, -2.0)
			elif best == "a":
				Sfx.play("buff", 1.15, -4.0)
		queue_redraw()
		var limit := 3.2
		var best_band := _best_band()
		if best_band == "s":
			limit = 5.6
		elif best_band == "a":
			limit = 4.3
		if clock >= limit:
			_finish()

	func _finish() -> void:
		if closed:
			return
		closed = true
		set_process(false)
		finished.emit()

	func _best_index() -> int:
		var found := 0
		var rank := -1
		var i := 0
		while i < prizes.size():
			var item: Dictionary = prizes[i]
			var here := _band_rank(str(item.get("band", "b")))
			if here >= rank:
				rank = here
				found = i
			i += 1
		return found

	func _best_band() -> String:
		if prizes.is_empty():
			return "b"
		var item: Dictionary = prizes[_best_index()]
		return str(item.get("band", "b"))

	func _band_rank(band: String) -> int:
		if band == "s":
			return 2
		if band == "a":
			return 1
		return 0

	func _draw() -> void:
		var w := size.x
		var h := size.y
		if w < 8.0 or h < 8.0 or prizes.is_empty():
			return
		var best := _best_index()
		var best_band := _best_band()
		var n := prizes.size()
		draw_rect(Rect2(Vector2.ZERO, size), Color(0.04, 0.02, 0.08, 0.86))
		var flash := clock - 0.5
		if flash > 0.0 and flash < 0.42:
			var fade := 1.0 - flash / 0.42
			var strength := 0.28
			var tint := Color(0.75, 0.86, 1.0)
			if best_band == "s":
				strength = 0.94
				tint = Color(1.0, 0.92, 0.55)
			elif best_band == "a":
				strength = 0.62
				tint = Color(0.86, 0.7, 1.0)
			draw_rect(Rect2(Vector2.ZERO, size), Color(tint.r, tint.g, tint.b, fade * strength))
		var reveal := clampf((clock - 1.05) / 0.45, 0.0, 1.0)
		var focus := Vector2(w * 0.5, h * 0.46)
		if reveal > 0.05 and best_band != "b":
			var glow := 150.0 + sin(clock * 4.0) * 10.0
			var glow_ink := Color(1.0, 0.78, 0.28, 0.28) if best_band == "s" else Color(0.72, 0.48, 1.0, 0.22)
			draw_circle(focus, glow * reveal, glow_ink)
		if reveal > 0.15:
			_burst(focus, best_band, reveal)
		var i := 0
		while i < n:
			if i != best:
				_paint_one(i, n, w, h, best, reveal, focus)
			i += 1
		_paint_one(best, n, w, h, best, reveal, focus)
		if reveal > 0.35:
			_title(focus, best_band, reveal)
		if clock > 1.15:
			var font := ThemeDB.fallback_font
			if font != null:
				draw_string(font, Vector2(0.0, h - 28.0), Tr.t("Tap to continue"), HORIZONTAL_ALIGNMENT_CENTER, w, 18, Color(1, 0.95, 0.8, 0.85))

	func _burst(focus: Vector2, band: String, reveal: float) -> void:
		var rays := 8
		var reach := 90.0
		var ink := Color(0.55, 0.78, 1.0, 0.45)
		var spin := 0.35
		if band == "s":
			rays = 22
			reach = 280.0
			ink = Color(1.0, 0.84, 0.32, 0.72)
			spin = 0.7
		elif band == "a":
			rays = 14
			reach = 170.0
			ink = Color(0.84, 0.62, 1.0, 0.6)
			spin = 0.5
		var r := 0
		while r < rays:
			var ang := clock * spin + float(r) * TAU / float(rays)
			var dir := Vector2(cos(ang), sin(ang))
			var side := Vector2(-dir.y, dir.x)
			var length := reach * reveal * (0.75 + 0.25 * sin(clock * 3.0 + float(r)))
			var wide := 10.0 if band == "s" else 6.0
			draw_colored_polygon(PackedVector2Array([
				focus,
				focus + dir * length + side * wide,
				focus + dir * length - side * wide,
			]), Color(ink.r, ink.g, ink.b, ink.a * reveal))
			r += 1
		var rings := 3 if band == "s" else (2 if band == "a" else 1)
		var k := 0
		while k < rings:
			var age := fposmod(clock * 0.55 + float(k) * 0.33, 1.0)
			var radius := 50.0 + age * (reach * 0.85)
			var alpha := (1.0 - age) * (0.85 if band == "s" else 0.45)
			draw_arc(focus, radius, 0.0, TAU, 40, Color(ink.r, ink.g, ink.b, alpha), 3.0 if band == "s" else 2.0)
			k += 1
		var bits := 36 if band == "s" else (16 if band == "a" else 8)
		var p := 0
		while p < bits:
			var ang2 := float(p) / float(bits) * TAU + clock * 0.8
			var dist := 30.0 + fposmod(clock * 70.0 + float(p) * 17.0, reach)
			var spark := focus + Vector2(cos(ang2), sin(ang2)) * dist * reveal
			var hot := Color("fff6c8") if p % 2 == 0 else ink
			draw_rect(Rect2(spark, Vector2(4, 6) if band == "s" else Vector2(3, 3)), Color(hot.r, hot.g, hot.b, 0.9))
			p += 1

	func _paint_one(i: int, n: int, w: float, h: float, best: int, reveal: float, focus: Vector2) -> void:
		var item: Dictionary = prizes[i]
		var band := str(item.get("band", "b"))
		var home := _slot(i, n, w, h)
		var enter := clampf(clock / 0.35, 0.0, 1.0)
		enter = enter * enter * (3.0 - 2.0 * enter)
		var at := Vector2(home.x, h + 90.0).lerp(home, enter)
		var fit := 1.0
		if n > 5:
			fit = 0.72
		elif n > 1:
			fit = 0.88
		var scale := fit
		var alpha := 1.0
		if i == best:
			var grown := 1.15
			if band == "s":
				grown = 1.82
			elif band == "a":
				grown = 1.42
			at = at.lerp(focus, reveal)
			scale = lerpf(fit, grown, reveal)
		else:
			alpha = lerpf(1.0, 0.38, reveal)
			scale = lerpf(fit, fit * 0.9, reveal)
		var shake := 0.0
		if clock < 1.05:
			var power := 2.0
			if i == best:
				power = 8.0 if band == "s" else (4.5 if band == "a" else 2.0)
			shake = sin(clock * 48.0 + float(i) * 1.7) * power
		at.x += shake
		var flip := clampf((clock - 0.45) / 0.5, 0.0, 1.0)
		var sx := absf(cos(flip * PI))
		if sx < 0.04:
			sx = 0.04
		draw_set_transform(at, 0.0, Vector2(sx * scale, scale))
		if flip < 0.5:
			_card_back()
		else:
			_card_face(band, str(item.get("text", "")), alpha)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

	func _slot(i: int, n: int, w: float, h: float) -> Vector2:
		if n <= 1:
			return Vector2(w * 0.5, h * 0.48)
		var cols := n if n <= 5 else 5
		var col := i % cols
		var row := int(float(i) / float(cols))
		var rows := 1 if n <= 5 else 2
		var fit := 0.72 if n > 5 else 0.88
		var gap_x := 168.0 * fit
		var gap_y := 210.0 * fit
		var x := w * 0.5 + (float(col) - float(cols - 1) * 0.5) * gap_x
		var y := h * 0.46 + (float(row) - float(rows - 1) * 0.5) * gap_y
		return Vector2(x, y)

	func _card_back() -> void:
		draw_rect(Rect2(-58, -80, 116, 160), Color("1a1030"))
		draw_rect(Rect2(-58, -80, 116, 160), Color("e6c36a"), false, 3.0)
		draw_rect(Rect2(-46, -68, 92, 136), Color("e6c36a"), false, 1.5)
		draw_circle(Vector2(0, -6), 16.0, Color("e6c36a"))
		draw_circle(Vector2(0, -6), 7.0, Color("fff6c8"))

	func _card_face(band: String, text: String, alpha: float) -> void:
		var cloth := Color("2f6f9f")
		var trim := Color("9fd4ff")
		var ink := Color("f3e6c8")
		if band == "s":
			cloth = Color("f2c14e")
			trim = Color("fff6c8")
			ink = Color("1c140e")
		elif band == "a":
			cloth = Color("7a4a9a")
			trim = Color("e4c6ff")
			ink = Color("f3e6c8")
		draw_rect(Rect2(-58, -80, 116, 160), Color(cloth.r, cloth.g, cloth.b, alpha))
		draw_rect(Rect2(-58, -80, 116, 160), Color(trim.r, trim.g, trim.b, alpha), false, 4.0)
		draw_rect(Rect2(-58, -80, 116, 28), Color(trim.r, trim.g, trim.b, alpha * 0.85))
		var font := ThemeDB.fallback_font
		if font == null:
			return
		var name := "Band S" if band == "s" else ("Band A" if band == "a" else "Band B")
		draw_string(font, Vector2(-54, -60), Tr.t(name), HORIZONTAL_ALIGNMENT_CENTER, 108, 16, Color(ink.r, ink.g, ink.b, alpha))
		var lines := _wrap(text)
		var y := 8.0
		var line_i := 0
		while line_i < lines.size():
			draw_string(font, Vector2(-52, y), lines[line_i], HORIZONTAL_ALIGNMENT_CENTER, 104, 13, Color(ink.r, ink.g, ink.b, alpha))
			y += 18.0
			line_i += 1

	func _wrap(text: String) -> PackedStringArray:
		var lines := PackedStringArray()
		var line := ""
		var count := 0
		var i := 0
		while i < text.length():
			var ch := text.substr(i, 1)
			if ch == " " and count >= 8 and line != "":
				lines.append(line)
				line = ""
				count = 0
				if lines.size() >= 4:
					return lines
				i += 1
				continue
			line += ch
			count += 1
			if count >= 14:
				lines.append(line)
				line = ""
				count = 0
				if lines.size() >= 4:
					return lines
			i += 1
		if line != "" and lines.size() < 4:
			lines.append(line)
		return lines

	func _title(focus: Vector2, band: String, reveal: float) -> void:
		var font := ThemeDB.fallback_font
		if font == null:
			return
		var name := "Band S" if band == "s" else ("Band A" if band == "a" else "Band B")
		var px := 28
		var ink := Color("9fd4ff")
		if band == "s":
			px = 54
			ink = Color("ffe38a")
		elif band == "a":
			px = 40
			ink = Color("e4c6ff")
		var y := focus.y - 168.0
		draw_string(font, Vector2(focus.x - 220.0, y), Tr.t(name), HORIZONTAL_ALIGNMENT_CENTER, 440, px, Color(ink.r, ink.g, ink.b, reveal))


class DrawStage:
	extends Control

	const Painter = preload("res://scripts/painter.gd")

	var kind: String = "weapon"
	var clock: float = 0.0

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		resized.connect(queue_redraw)

	func _process(delta: float) -> void:
		if not is_visible_in_tree():
			return
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var w := size.x
		var h := size.y
		if w < 8.0 or h < 8.0:
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color("2a140c"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(w * 0.12, 18),
			Vector2(w * 0.88, 18),
			Vector2(w * 0.94, h * 0.72),
			Vector2(w * 0.06, h * 0.72),
		]), Color("6a3018"))
		draw_circle(Vector2(w * 0.5, h * 0.42), h * 0.16, Color("e09040"))
		draw_circle(Vector2(w * 0.5, h * 0.4), h * 0.08, Color("ffd27a"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(0, 0), Vector2(w * 0.22, 0), Vector2(w * 0.14, h), Vector2(0, h),
		]), Color("9a3050"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(w, 0), Vector2(w * 0.78, 0), Vector2(w * 0.86, h), Vector2(w, h),
		]), Color("9a3050"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(0, 0), Vector2(w * 0.1, 0), Vector2(w * 0.06, h), Vector2(0, h),
		]), Color("6a1834"))
		draw_colored_polygon(PackedVector2Array([
			Vector2(w, 0), Vector2(w * 0.9, 0), Vector2(w * 0.94, h), Vector2(w, h),
		]), Color("6a1834"))
		draw_line(Vector2(w * 0.2, 0), Vector2(w * 0.13, h), Color("e6c36a"), 4.0)
		draw_line(Vector2(w * 0.8, 0), Vector2(w * 0.87, h), Color("e6c36a"), 4.0)
		draw_rect(Rect2(0, 0, w, 22), Color("8a3050"))
		draw_line(Vector2(0, 22), Vector2(w, 22), Color("e6c36a"), 3.0)
		var plank := 0
		while plank < 5:
			var y := h * (0.7 + float(plank) * 0.05)
			draw_line(Vector2(w * 0.08, y), Vector2(w * 0.92, y + 6.0), Color("6a4a2c"), 2.0)
			plank += 1
		draw_colored_polygon(PackedVector2Array([
			Vector2(w * 0.1, h * 0.68),
			Vector2(w * 0.9, h * 0.68),
			Vector2(w * 0.98, h),
			Vector2(w * 0.02, h),
		]), Color("8a5a32", 0.55))
		var i := 0
		while i < 18:
			var ang := clock * 0.7 + float(i) * TAU / 18.0
			var at := Vector2(w * 0.5, h * 0.32) + Vector2(cos(ang) * w * 0.3, sin(ang * 1.3) * h * 0.2)
			var tint := Color("e6c36a")
			if i % 3 == 1:
				tint = Color("f3e6c8")
			elif i % 3 == 2:
				tint = Color("ff8a6a")
			draw_rect(Rect2(at, Vector2(4, 6)), tint)
			i += 1
		var along := fposmod(clock, 1.2) / 1.2
		if kind == "skin":
			_dresses(w, h)
		elif kind == "character":
			_clan(w, h)
		else:
			_arms(w, h, along)
		var font := ThemeDB.fallback_font
		var title := "Weapon draw"
		if kind == "skin":
			title = "Skin draw"
		elif kind == "character":
			title = "Character draw"
		draw_rect(Rect2(w * 0.22, h - 42.0, w * 0.56, 32.0), Color("c44536"))
		draw_rect(Rect2(w * 0.22, h - 42.0, w * 0.56, 32.0), Color("e6c36a"), false, 2.0)
		draw_string(font, Vector2(w * 0.22, h - 18.0), Tr.t(title), HORIZONTAL_ALIGNMENT_CENTER, w * 0.56, 18, Color("fff6c8"))

	func _arms(w: float, h: float, along: float) -> void:
		var spots: Array = [
			["sword", "fire", 0.28],
			["bow", "ice", 0.44],
			["wand", "lightning", 0.58],
			["sword", "dark", 0.74],
		]
		var i := 0
		while i < spots.size():
			var spot: Array = spots[i]
			var at := Vector2(w * float(spot[2]), h * 0.58)
			draw_set_transform(at, 0.0, Vector2(1.85, 1.85))
			Painter.paint_weapon_show(self, str(spot[0]), str(spot[1]), fposmod(along + float(i) * 0.18, 1.0))
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
			i += 1

	func _dresses(w: float, h: float) -> void:
		var looks: Array = [
			[Color("c44536"), Color("e6c36a")],
			[Color("2f6f9f"), Color("9fd4ff")],
			[Color("e2b034"), Color("fff1b8")],
			[Color("e8e4f2"), Color("f7f4ea")],
			[Color("1a1220"), Color("c9a24a")],
		]
		var i := 0
		while i < looks.size():
			var ink: Array = looks[i]
			var cloth: Color = ink[0]
			var trim: Color = ink[1]
			var at := Vector2(w * (0.22 + float(i) * 0.14), h * 0.66)
			draw_circle(at + Vector2(0, -78), 16.0, Color("f0c9a0"))
			draw_colored_polygon(PackedVector2Array([
				at + Vector2(-22, -58),
				at + Vector2(22, -58),
				at + Vector2(30, 36),
				at + Vector2(-30, 36),
			]), cloth)
			draw_line(at + Vector2(-18, -30), at + Vector2(18, -18), trim, 5.0)
			draw_line(at + Vector2(-26, 28), at + Vector2(26, 28), trim, 4.0)
			i += 1

	func _clan(w: float, h: float) -> void:
		var left := Vector2(w * 0.38, h * 0.66)
		draw_circle(left + Vector2(0, -86), 18.0, Color("fff6c8"))
		draw_colored_polygon(PackedVector2Array([
			left + Vector2(-26, -64),
			left + Vector2(26, -64),
			left + Vector2(34, 40),
			left + Vector2(-34, 40),
		]), Color("f2c14e"))
		draw_circle(left + Vector2(-6, -88), 2.4, Color("1c140e"))
		draw_circle(left + Vector2(6, -88), 2.4, Color("1c140e"))
		draw_line(left + Vector2(-16, -20), left + Vector2(16, -8), Color("fff6c8"), 4.0)
		var right := Vector2(w * 0.64, h * 0.58)
		draw_circle(right, 48.0, Color(0.1, 0.06, 0.16, 0.92))
		draw_arc(right, 48.0, 0.0, TAU, 28, Color("c9a24a"), 3.0)
		draw_string(ThemeDB.fallback_font, right + Vector2(-14, 12), "?", HORIZONTAL_ALIGNMENT_LEFT, 40, 36, Color("d6ff6a"))


class PrizeCard:
	extends Button

	const Painter = preload("res://scripts/painter.gd")

	var band: String = "b"
	var kind: String = "weapon"
	var ink: Color = Color("1c140e")
	var marked: bool = false

	func _ready() -> void:
		text = ""
		focus_mode = Control.FOCUS_NONE
		resized.connect(queue_redraw)

	func _draw() -> void:
		var mid := Vector2(size.x * 0.5, size.y * 0.38)
		if kind == "weapon":
			var family := "sword"
			var element := "fire"
			if band == "a":
				family = "wand"
				element = "ice"
			elif band == "b":
				family = "bow"
				element = "lightning"
			draw_set_transform(mid, 0.0, Vector2(0.72, 0.72))
			Painter.paint_weapon_show(self, family, element, 0.7 if band != "b" else 0.2)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		elif kind == "skin":
			var cloth := Color("e8e4f2") if band == "s" else (Color("e7a0b8") if band == "a" else Color("d7ddd8"))
			draw_circle(mid + Vector2(0, -16), 8.0, Color("f0c9a0"))
			draw_colored_polygon(PackedVector2Array([
				mid + Vector2(-12, -6),
				mid + Vector2(12, -6),
				mid + Vector2(14, 22),
				mid + Vector2(-14, 22),
			]), cloth)
		else:
			if band == "s":
				draw_circle(mid, 16.0, Color("1a1224"))
				draw_arc(mid, 16.0, 0.0, TAU, 18, Color("e6c36a"), 2.0)
				draw_string(ThemeDB.fallback_font, mid + Vector2(-8, 8), "?", HORIZONTAL_ALIGNMENT_LEFT, 20, 18, Color("d6ff6a"))
			else:
				draw_circle(mid, 14.0, Color("f2c14e") if band == "a" else Color("e6c36a"))
		var name := "Band S" if band == "s" else ("Band A" if band == "a" else "Band B")
		draw_string(ThemeDB.fallback_font, Vector2(4.0, size.y - 8.0), Tr.t(name), HORIZONTAL_ALIGNMENT_CENTER, size.x - 8.0, 16, ink)
		if marked:
			draw_rect(Rect2(4, 4, size.x - 8, size.y - 8), Color("fff6c8"), false, 3.0)


class WeaponShow:
	extends Button

	const Painter = preload("res://scripts/painter.gd")

	var family: String = ""
	var element: String = ""
	var caption: String = ""
	var skill_line: String = ""
	var level: int = 0
	var marked: bool = false
	var chosen: bool = false
	var locked: bool = false
	var future: bool = false
	var ink: Color = Color("1c140e")
	var clock: float = 0.0

	func _ready() -> void:
		text = ""
		focus_mode = Control.FOCUS_NONE
		resized.connect(queue_redraw)

	func _process(delta: float) -> void:
		if family == "" or not is_visible_in_tree():
			return
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var foot := 44.0 if skill_line != "" else 26.0
		var art_h := size.y - foot
		if art_h < 20.0:
			return
		if family != "":
			var zoom := minf((size.x - 28.0) / 92.0, (art_h - 8.0) / 58.0)
			zoom = clampf(zoom, 0.45, 2.2)
			draw_set_transform(Vector2(size.x * 0.5, art_h * 0.56), 0.0, Vector2(zoom, zoom))
			Painter.paint_weapon_show(self, family, element, fposmod(clock, 1.15) / 1.15)
			draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		var font := ThemeDB.fallback_font
		if level > 0:
			draw_rect(Rect2(8.0, 8.0, 52.0, 20.0), Color("1c140e"))
			draw_string(font, Vector2(12.0, 23.0), Tr.t("Lv.") + " %d" % level, HORIZONTAL_ALIGNMENT_LEFT, 46.0, 13, Color("fff6c8"))
		var name_y := size.y - 22.0 if skill_line != "" else size.y - 8.0
		draw_string(font, Vector2(6.0, name_y), Tr.t(caption), HORIZONTAL_ALIGNMENT_CENTER, size.x - 12.0, 15, ink)
		if skill_line != "":
			draw_string(font, Vector2(6.0, size.y - 6.0), skill_line, HORIZONTAL_ALIGNMENT_CENTER, size.x - 12.0, 12, Color("5c4636"))
		if marked or chosen:
			var ring := Color("2e8b57") if marked else Color("e6c36a")
			draw_rect(Rect2(4.0, 4.0, size.x - 8.0, size.y - 8.0), ring, false, 3.0)
		if future:
			var lock_ink := Color("1c140e")
			var cx := size.x * 0.5
			var cy := art_h * 0.42
			draw_rect(Rect2(6.0, 4.0, size.x - 12.0, art_h - 6.0), Color(0.93, 0.9, 0.84, 0.55))
			draw_arc(Vector2(cx, cy - 20.0), 20.0, PI, TAU, 20, lock_ink, 6.0, true)
			draw_rect(Rect2(cx - 24.0, cy - 6.0, 48.0, 36.0), lock_ink, true)
			draw_circle(Vector2(cx, cy + 10.0), 4.0, Color("e4ddd2"))
		elif locked:
			var lock_ink := Color("1c140e")
			var cx := size.x - 22.0
			var cy := 24.0
			draw_arc(Vector2(cx, cy - 5.0), 6.0, PI, TAU, 12, lock_ink, 2.4, true)
			draw_rect(Rect2(cx - 7.0, cy - 1.0, 14.0, 11.0), lock_ink, true)
			draw_circle(Vector2(cx, cy + 3.0), 1.6, Color("e4ddd2"))


class CharacterStage:
	extends Control

	const Painter = preload("res://scripts/painter.gd")

	var kind: String = "sword"
	var sheet: bool = false
	var dress: String = ""
	var held: Array = []
	var motion: bool = false
	var cheer: float = 0.0
	var clock: float = 0.0

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		resized.connect(queue_redraw)

	func _process(delta: float) -> void:
		if not motion or not is_visible_in_tree():
			return
		clock += delta
		cheer = maxf(0.0, cheer - delta)
		queue_redraw()

	func _draw() -> void:
		var head_y := -34.0
		var foot_y := 24.0
		var span_x := 78.0
		if kind == "horse":
			head_y = -36.0
			foot_y = 26.0
			span_x = 92.0
		elif kind == "moth" or kind == "glut" or kind == "brood" or kind == "oni" or kind == "crow" or kind == "cow" or kind == "elder" or kind == "shell" or kind == "boss":
			head_y = -56.0
			foot_y = 32.0
			span_x = 120.0
		if kind == "hero" and not sheet and (dress == "festival" or dress == "river" or dress == "gold" or dress == "moon" or dress == "eclipse"):
			head_y = -88.0
			foot_y = 26.0
			span_x = 168.0
		if kind == "hero" and not sheet and dress == "":
			head_y = -64.0
			foot_y = 26.0
			span_x = 96.0
		var span_y := foot_y - head_y
		var zoom := minf((size.x - 12.0) / span_x, (size.y - 16.0) / span_y)
		zoom = clampf(zoom, 0.35, 4.2)
		var hop := 0.0
		if cheer > 0.0:
			hop = absf(sin(clock * 9.0)) * 16.0
			zoom *= 0.9 + sin(clock * 7.0) * 0.04
		var origin_y := 6.0 - head_y * zoom - hop
		if origin_y + foot_y * zoom > size.y - 4.0:
			origin_y = size.y - 4.0 - foot_y * zoom
		var origin := Vector2(size.x * 0.5, origin_y)
		draw_set_transform(origin, 0.0, Vector2(zoom, zoom))
		var look: Dictionary = Painter.look_as(kind, sheet, false, dress)
		if not held.is_empty():
			look["held"] = held
		if not Painter.wears_own(kind) and str(look.get("faction", "")) != "ninja":
			look = Painter.dress_foe(look)
		var phase := "model"
		var along := 0.0
		var beat := 0
		if motion:
			var pace := 2.4 if cheer > 0.0 else 1.0
			var span := fmod(clock * pace, 2.2)
			if span < 0.55:
				phase = "march"
				along = span / 0.55
			else:
				phase = "act"
				var act := (span - 0.55) / 1.65
				beat = mini(3, int(act * 4.0))
				along = clampf(act * 4.0 - float(beat), 0.0, 1.0)
		Painter.paint_local(self, look, {"phase": phase, "t": along, "clock": clock, "beat": beat, "flash": 0.0})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
		if cheer <= 0.0:
			return
		var glow: float = clampf(cheer / 2.6, 0.25, 1.0)
		var spark := 0
		while spark < 8:
			var ang: float = clock * 3.4 + float(spark) * TAU / 8.0
			var rad: float = 28.0 + float(spark % 3) * 10.0
			var at := Vector2(size.x * 0.5, origin_y - 36.0) + Vector2(cos(ang) * rad, sin(ang) * 14.0)
			draw_circle(at, 3.2, Color(1.0, 0.86, 0.4, glow))
			spark += 1
		var heart := Vector2(size.x * 0.5 + 22.0, origin_y - 62.0)
		draw_circle(heart + Vector2(-4, 0), 4.0, Color(0.95, 0.35, 0.42, glow))
		draw_circle(heart + Vector2(4, 0), 4.0, Color(0.95, 0.35, 0.42, glow))
		draw_circle(heart + Vector2(0, 4), 3.2, Color(0.95, 0.35, 0.42, glow))


class Portrait:
	extends Control

	const Painter = preload("res://scripts/painter.gd")

	var kind: String = "sword"
	var sheet: bool = false
	var navy: bool = false
	var dress: String = ""
	var held: Array = []
	var fit: bool = false

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		if fit:
			clip_contents = true
		resized.connect(queue_redraw)

	func _draw() -> void:
		var head_y := -34.0
		var foot_y := 24.0
		var span_x := 78.0
		if kind == "horse":
			head_y = -42.0
			foot_y = 26.0
			span_x = 104.0
		elif kind == "moth" or kind == "glut" or kind == "brood" or kind == "oni" or kind == "crow" or kind == "cow" or kind == "elder" or kind == "shell" or kind == "general":
			head_y = -56.0
			foot_y = 32.0
			span_x = 120.0
		if fit:
			head_y = -52.0
			foot_y = 28.0
			span_x = 104.0
		if kind == "hero" and not sheet and (dress == "festival" or dress == "river" or dress == "gold" or dress == "moon" or dress == "eclipse"):
			head_y = -88.0
			foot_y = 26.0
			span_x = 168.0
		if kind == "hero" and not sheet and dress == "":
			head_y = -64.0
			foot_y = 26.0
			span_x = 96.0
		var span_y := foot_y - head_y
		var zoom := minf((size.x - 12.0) / span_x, (size.y - 8.0) / span_y)
		if fit:
			zoom = clampf(zoom, 0.35, 4.0)
		else:
			zoom = clampf(zoom, 3.2, 8.2)
		var origin_y := 4.0 - head_y * zoom
		if origin_y + foot_y * zoom > size.y - 4.0:
			origin_y = size.y - 4.0 - foot_y * zoom
		var origin := Vector2(size.x * 0.46, origin_y)
		var look: Dictionary = Painter.look_as(kind, sheet, false, dress)
		if not held.is_empty():
			look["held"] = held
		if not Painter.wears_own(kind):
			look = Painter.dress_foe(look)
		draw_set_transform(origin, 0.0, Vector2(zoom, zoom))
		Painter.paint_local(self, look, {
			"phase": "model",
			"t": 0.0,
			"clock": 0.0,
			"flash": 0.0,
			"beat": 0,
		})
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


class GearButton:
	extends Button

	func _ready() -> void:
		var empty := StyleBoxEmpty.new()
		add_theme_stylebox_override("normal", empty)
		add_theme_stylebox_override("hover", empty)
		add_theme_stylebox_override("pressed", empty)
		add_theme_stylebox_override("disabled", empty)
		add_theme_stylebox_override("focus", empty)
		focus_mode = Control.FOCUS_NONE
		resized.connect(queue_redraw)

	func _draw() -> void:
		var center := size * 0.5
		var radius := minf(size.x, size.y) * 0.36
		draw_circle(center, radius + 4.0, Color("3e2412"))
		draw_circle(center, radius, Color("e6c36a"))
		var tooth := 0
		while tooth < 8:
			var ang := float(tooth) / 8.0 * TAU
			var tip := center + Vector2(cos(ang), sin(ang)) * (radius + 1.0)
			draw_circle(tip, radius * 0.28, Color("6b4124"))
			tooth += 1
		draw_circle(center, radius * 0.46, Color("f6e6c4"))
		draw_circle(center, radius * 0.18, Color("6b4124"))


class SkinDot:
	extends Control

	var on: bool = false

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void:
		var center := Vector2(8.0, size.y * 0.5)
		var ink := Color("3e9a4a") if on else Color("b7a894")
		draw_arc(center, 6.0, 0.0, TAU, 16, ink, 2.0, true)
		if on:
			draw_circle(center, 3.4, ink)


class SkinChip:
	extends Button

	var on: bool = false
	var title: String = ""

	func _ready() -> void:
		text = ""
		focus_mode = Control.FOCUS_NONE
		var empty := StyleBoxEmpty.new()
		add_theme_stylebox_override("normal", empty)
		add_theme_stylebox_override("hover", empty)
		add_theme_stylebox_override("pressed", empty)
		add_theme_stylebox_override("disabled", empty)
		add_theme_stylebox_override("focus", empty)
		var row := HBoxContainer.new()
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_theme_constant_override("separation", 6)
		add_child(row)
		var dot := SkinDot.new()
		dot.on = on and not disabled
		dot.custom_minimum_size = Vector2(16, 22)
		dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(dot)
		var ink := Color("8a8175") if disabled else Color("1c140e")
		var name := UiSkin.label(title, 15, ink)
		name.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(name)
		var shown := Tr.t(title)
		var font := name.get_theme_font("font")
		var fsize := name.get_theme_font_size("font_size")
		var wide := font.get_string_size(shown, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize).x
		custom_minimum_size = Vector2(ceili(wide) + 30, 30)


class StripeWell:
	extends Control

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		resized.connect(queue_redraw)

	func _draw() -> void:
		var stripe := 12.0
		var x := 0.0
		var flip := false
		while x < size.x:
			var ink := Color("d4e6f7") if flip else Color("eef6fc")
			draw_rect(Rect2(x, 0, stripe + 1.0, size.y), ink)
			flip = not flip
			x += stripe
		draw_rect(Rect2(1, 1, maxf(0.0, size.x - 2.0), maxf(0.0, size.y - 2.0)), Color("d4a24a"), false, 3.0)


class SkinPreview:
	extends Control

	const Painter = preload("res://scripts/painter.gd")
	var kind: String = "sword"
	var sheet: bool = false
	var navy: bool = false
	var dress: String = ""
	var clock: float = 0.0

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		resized.connect(queue_redraw)

	func _process(delta: float) -> void:
		if not is_visible_in_tree():
			return
		clock += delta
		queue_redraw()

	func _draw() -> void:
		var origin := Vector2(size.x * 0.5, size.y * 0.74)
		var zoom := 2.05
		if kind == "horse" and not navy:
			zoom = 1.65
			origin.y = size.y * 0.8
		draw_set_transform(origin, 0.0, Vector2(zoom, zoom))
		var look: Dictionary = Painter.look_as(kind, sheet, false, dress)
		var span := fmod(clock, 2.2)
		var phase := "march"
		var beat := 0
		var along := 0.0
		if span < 0.7:
			along = span / 0.7
		else:
			phase = "act"
			var act := (span - 0.7) / 1.5
			beat = mini(3, int(act * 4.0))
			along = clampf(act * 4.0 - float(beat), 0.0, 1.0)
		var pose := {"phase": phase, "t": along, "clock": clock, "beat": beat}
		Painter.paint_local(self, look, pose)
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


