extends CanvasLayer
## 3.0 테스트용: 고도트에서 실행했을 때만 F7 로 사건 목록을 열어 그 장면부터 바로 플레이한다.
## 웹·exe 로 내보낸 게임(릴리스)에서는 아무것도 하지 않는다.
## 목록을 고치려면 아래 EVENTS 만 바꾸면 된다.
##   area = 지역, x = 시작 위치, spawn = 등장 지점, mount = 말 타고 시작, run = 들어가자마자 실행할 대사,
##   flags = 이 지역 안에서 미리 켜 둘 진행 표시 (앞 지역들 것은 자동으로 켜짐)

const ORDER := ["gotaek", "golmok", "seunim", "road1", "road2", "road3", "sinnyeong", "sinnyeong_morning",
	"search_pass", "road4", "seonang", "uiheung", "uiheung_morning", "road5", "sindang", "gisoe",
	"road6", "road7", "road8", "past", "hall"]

## 각 지역을 끝까지 지나면 켜지는 진행 표시 (선택지는 한쪽만)
const AREA_FLAGS := {
	"gotaek": ["talked_grandma", "honest_grandma", "asked_secret", "bowed_father", "saw_erased_name", "shrine_flicker"],
	"golmok": ["golmok_called", "talked_seo", "golmok_b1", "seo_following"],
	"seunim": ["seunim_entered", "got_map", "learned_footprints", "saw_pine", "teacher_saw", "map_guide"],
	"road1": ["road1_started", "road1_b1", "road1_b2"],
	"road2": ["road2_started", "road2_b1", "road2_b2", "road2_b3", "pavilion_asked", "rested", "ate_potato", "seo_trust", "road2_sunset_seen"],
	"road3": ["nageune_called", "talked_nageune", "met_nageune", "road3_b1", "road3_b2", "flame_seen", "nageune_gone_seen",
		"fork_started", "fork_done", "flame_hold", "rock_done", "road3_b3", "guide_seen", "flame_gone", "got_pipe", "said_name_near_flame"],
	"sinnyeong": ["sinnyeong_entered", "talked_jumo", "told_jumo_flame", "heard_cheongwol", "heard_sealer", "heard_white_beast",
		"seo_drink_done", "promise_made", "door_talked", "saw_bluemoon", "chapter1_clear"],
	"sinnyeong_morning": ["ch2_woke", "talked_jumo2", "ch2_decided", "searched_seo", "got_talisman"],
	"search_pass": ["search_started", "search_prints_seen", "search_rocks_seen", "search_fork_seen", "got_coins", "search_done", "blood_map"],
	"road4": ["ch2_road_started", "road4_b1", "flame2_seen", "road4_b2", "help2_started", "help2_done", "ch2_prints_seen", "road4_b3",
		"ch2_doubted", "ch2_voice_started", "voice_done", "said_name_ch2", "thanked_flame", "saw_hair", "flame2_gone"],
	"seonang": ["seonang_entered", "seonang_b1", "seonang_b2", "got_rope", "put_stone", "seonang_cairn_done", "seonang_stones"],
	"uiheung": ["uiheung_entered", "talked_oldman", "drank_water", "told_name", "opened_door", "answered_voice"],
	"uiheung_morning": ["ch3_woke", "farewell_done", "ch3_lookback"],
	"road5": ["ch3_started", "flame3_seen", "called_father", "road5_b1", "ch3_procession_seen", "saw_myeongjeong", "road5_b2",
		"ch3_voice_heard", "road5_b3", "ch3_crows_seen"],
	"sindang": ["sindang_entered", "wolseon_done", "doubted_flame", "ch3_bell", "sindang_hold"],
	"gisoe": ["gisoe_started", "gisoe_b1", "gisoe_b2", "gisoe_b3", "gisoe_b6", "gisoe_b4", "gisoe_b7", "gisoe_b5", "gisoe_beast", "ch3_clear"],
	"road6": ["ch4_started", "road6_b1", "ch4_fig1", "road6_b2", "road6_b3", "road6_b4", "ch4_hands_seen"],
	"road7": ["saejae_entered", "flame4_seen", "ch4_coins_trail", "ch4_eyes_seen", "road7_b1", "ch4_woman_met", "ch4_woman_done",
		"woman_gone", "got_ring", "road7_b2", "road7_b3"],
	"road8": ["ch4_horse_seen", "road8_b1", "road8_b2", "ch4_chase", "chase_done", "road8_b3", "road8_b4", "road8_b5", "sandal_found", "ch4_done"],
	"past": ["past_started", "sealed"],
}
const AREA_ITEMS := {
	"gotaek": ["potato"], "seunim": ["map"], "road3": ["pipe"], "sinnyeong_morning": ["talisman"],
	"search_pass": ["coins"], "seonang": ["rope"], "uiheung": ["water"], "sindang": ["bell"],
	"road7": ["ring"], "road8": ["sandal"],
}

const EVENTS := [
	{"label": "1장 · 최씨 고택 시작 (할머니)", "area": "gotaek", "intro": true},
	{"label": "1장 · 골목에서 서문경 · 말 타기", "area": "golmok", "x": 700},
	{"label": "1장 · 스승님 댁", "area": "seunim", "x": 200, "mount": true},
	{"label": "1장 · 들판 길 출발", "area": "road1", "x": 200, "mount": true},
	{"label": "1장 · 영천 가는 길 · 정자 · 노을", "area": "road2", "x": 5500, "mount": true},
	{"label": "1장 · 산길 · 나그네 · 푸른 불", "area": "road3", "x": 500, "mount": true},
	{"label": "1장 · 산사태", "area": "road3", "x": 5600, "mount": true,
		"flags": ["nageune_called", "talked_nageune", "met_nageune", "flame_seen", "nageune_gone_seen", "fork_started", "fork_done"]},
	{"label": "1장 · 신녕 주막거리 (주모 · 평상)", "area": "sinnyeong", "x": 200, "mount": true},
	{"label": "2장 · 이튿날 아침 (문경이가 없다)", "area": "sinnyeong_morning", "spawn": "start", "run": "ch2_wake"},
	{"label": "2장 · 고갯길에서 문경이 흔적 찾기", "area": "search_pass", "spawn": "right",
		"flags": ["talked_jumo2", "ch2_decided", "searched_seo", "got_talisman", "ch2_woke"]},
	{"label": "2장 · 의흥 가는 산길 (도깨비불 · 목소리)", "area": "road4", "x": 300, "mount": true},
	{"label": "2장 · 서낭당 고개", "area": "seonang", "x": 200, "mount": true},
	{"label": "2장 · 의흥 노인의 초가", "area": "uiheung", "x": 200, "mount": true},
	{"label": "3장 · 함창 가는 길 (장례 행렬)", "area": "road5", "x": 300, "mount": true},
	{"label": "3장 · 길가의 신당 (무당 방울)", "area": "sindang", "x": 300, "mount": true},
	{"label": "3장 · 기괴한 숲 · 불가사리", "area": "gisoe", "x": 7900,
		"flags": ["gisoe_started", "gisoe_b1", "gisoe_b2", "gisoe_b3", "gisoe_b6", "gisoe_b4", "gisoe_b7"]},
	{"label": "4장 · 어두운 숲 (실루엣 · 손)", "area": "road6", "x": 300},
	{"label": "4장 · 문경새재 (흐느끼는 여인)", "area": "road7", "x": 300},
	{"label": "4장 · 허수아비 추격", "area": "road8", "x": 2600, "flags": ["ch4_horse_seen", "road8_b1", "road8_b2"]},
	{"label": "4장 · 짚신 · 어둑시니 등장", "area": "road8", "x": 9800,
		"flags": ["ch4_horse_seen", "road8_b1", "road8_b2", "ch4_chase", "chase_done", "road8_b3", "road8_b4", "road8_b5"]},
	{"label": "끝장 · 최인백의 봉인 (과거)", "area": "past", "spawn": "seal", "run": "end_curse"},
	{"label": "끝장 · 한양 과거시험장", "area": "hall", "x": 300},
]

var _open := false
var _sel := 0
var _box: Control
var _rows: Array[Label] = []

func _ready() -> void:
	if not OS.is_debug_build():
		set_process_unhandled_input(false)
		return
	layer = 120
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_F7:
			_toggle()
			get_viewport().set_input_as_handled()
			return
		if not _open:
			return
		match event.keycode:
			KEY_UP, KEY_W:
				_select(_sel - 1)
			KEY_DOWN, KEY_S:
				_select(_sel + 1)
			KEY_PAGEUP:
				_select(_sel - 8)
			KEY_PAGEDOWN:
				_select(_sel + 8)
			KEY_ENTER, KEY_KP_ENTER, KEY_E, KEY_SPACE:
				_jump(_sel)
			KEY_ESCAPE, KEY_BACKSPACE:
				_toggle()
		get_viewport().set_input_as_handled()
	elif _open and event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_select(_sel - 1)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_select(_sel + 1)
		get_viewport().set_input_as_handled()

func _toggle() -> void:
	_open = not _open
	if _open:
		_build()
		get_tree().paused = true
	else:
		if is_instance_valid(_box):
			_box.queue_free()
		_rows.clear()
		get_tree().paused = UI.overlay != ""

func _build() -> void:
	_box = Control.new()
	_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_box)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.82)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	_box.add_child(dim)
	var title := Label.new()
	title.text = "테스트 · 장면 바로가기   (↑↓ 고르기 · Enter 이동 · Esc 닫기 · 고도트에서만 보임)"
	title.position = Vector2(60, 22)
	title.add_theme_font_override("font", Game.font_ui)
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color("e8c98a"))
	_box.add_child(title)
	_rows.clear()
	for i in EVENTS.size():
		var l := Label.new()
		l.text = "%2d.  %s" % [i + 1, EVENTS[i].label]
		var col := i / 11
		l.position = Vector2(60 + col * 600, 70 + (i % 11) * 56)
		l.size = Vector2(580, 48)
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.add_theme_font_override("font", Game.font_ui)
		l.add_theme_font_size_override("font_size", 22)
		l.mouse_filter = Control.MOUSE_FILTER_STOP
		var idx := i
		l.mouse_entered.connect(func(): _select(idx))
		l.gui_input.connect(func(ev):
			if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
				_jump(idx))
		_box.add_child(l)
		_rows.append(l)
	_select(_sel)

func _select(i: int) -> void:
	_sel = clampi(i, 0, EVENTS.size() - 1)
	for k in _rows.size():
		var on := k == _sel
		_rows[k].add_theme_color_override("font_color", Color("fff3d6") if on else Color("9c9488"))
		_rows[k].text = ("▶ " if on else "    ") + "%2d.  %s" % [k + 1, EVENTS[k].label]

func _jump(i: int) -> void:
	var ev: Dictionary = EVENTS[i]
	_open = false
	if is_instance_valid(_box):
		_box.queue_free()
	_rows.clear()
	UI.close_all()
	UI.clear_log()
	UI.set_hud_visible(true)
	UI.set_black(false)
	get_tree().paused = false
	Game.new_state()
	var area: String = ev.area
	for a in ORDER:
		if a == area:
			break
		for f in AREA_FLAGS.get(a, []):
			Game.set_flag(f)
		for it in AREA_ITEMS.get(a, []):
			if not it in Game.state.items:
				Game.state.items.append(it)
	for f in ev.get("flags", []):
		Game.set_flag(f)
	if ev.get("intro", false):
		Game.pending = {"intro": true}
		get_tree().change_scene_to_file("res://scenes/field.tscn")
		return
	var r := {"type": "area", "area": area, "spawn": ev.get("spawn", "left")}
	for k in ["x", "run"]:
		if ev.has(k):
			r[k] = ev[k]
	if ev.get("mount", false):
		r["mount"] = true
	else:
		r["dismount"] = true
	Game.route(r)
