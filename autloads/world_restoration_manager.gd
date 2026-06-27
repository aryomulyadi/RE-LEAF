extends Node

var world: Node2D
var _applied_up_to: int = 0

const THRESHOLDS: Dictionary = {
	2: [
		{ "path": "DeadTrees/DeadTree1", "prop": "color", "to": Color(0.50, 0.30, 0.12), "dur": 1.5 },
		{ "path": "DeadTrees/DeadTree2", "prop": "color", "to": Color(0.50, 0.30, 0.12), "dur": 1.5 },
		{ "path": "DeadTrees/DeadTree3", "prop": "color", "to": Color(0.45, 0.28, 0.10), "dur": 1.5 },
		{ "path": "GrassPatches", "prop": "modulate", "to": Color(0.70, 0.85, 0.60), "dur": 1.5 },
	],
	3: [
		{ "path": "DeadTrees/DeadTree1/DeadTree1Top", "prop": "color", "to": Color(0.30, 0.50, 0.15), "dur": 2.0 },
		{ "path": "DeadTrees/DeadTree2/DeadTree2Top", "prop": "color", "to": Color(0.30, 0.50, 0.15), "dur": 2.0 },
		{ "path": "DeadTrees/DeadTree3/DeadTree3Top", "prop": "color", "to": Color(0.25, 0.40, 0.12), "dur": 2.0 },
		{ "path": "Pond/Visual", "prop": "color", "to": Color(0.30, 0.60, 0.90, 0.75), "dur": 2.0 },
	],
	5: [
		{ "path": "DeadTrees/DeadTree1", "prop": "color", "to": Color(0.50, 0.35, 0.15), "dur": 1.5 },
		{ "path": "DeadTrees/DeadTree2", "prop": "color", "to": Color(0.50, 0.35, 0.15), "dur": 1.5 },
		{ "path": "DeadTrees/DeadTree3", "prop": "color", "to": Color(0.45, 0.32, 0.12), "dur": 1.5 },
		{ "path": "DeadTrees/DeadTree1/DeadTree1Top", "prop": "color", "to": Color(0.20, 0.70, 0.20), "dur": 2.0 },
		{ "path": "DeadTrees/DeadTree2/DeadTree2Top", "prop": "color", "to": Color(0.20, 0.70, 0.20), "dur": 2.0 },
		{ "path": "DeadTrees/DeadTree3/DeadTree3Top", "prop": "color", "to": Color(0.15, 0.60, 0.15), "dur": 2.0 },
		{ "path": "GrassPatches", "prop": "modulate", "to": Color(1.00, 1.00, 1.00), "dur": 1.5 },
		{ "path": "RestorationEffects/GlowDot1", "prop": "modulate:a", "to": 1.0, "dur": 1.0 },
		{ "path": "RestorationEffects/GlowDot2", "prop": "modulate:a", "to": 1.0, "dur": 1.0 },
		{ "path": "RestorationEffects/GlowDot3", "prop": "modulate:a", "to": 1.0, "dur": 1.0 },
		{ "path": "RestorationEffects/GlowDot4", "prop": "modulate:a", "to": 1.0, "dur": 1.0 },
		{ "path": "RestorationEffects/GlowDot5", "prop": "modulate:a", "to": 1.0, "dur": 1.0 },
	],
	8: [
		{ "path": "Pond/Visual", "prop": "color", "to": Color(0.20, 0.70, 1.00, 0.80), "dur": 2.0 },
		{ "path": "StoneArea/Stone1", "prop": "modulate", "to": Color(0.75, 0.85, 0.70), "dur": 2.0 },
		{ "path": "StoneArea/Stone2", "prop": "modulate", "to": Color(0.75, 0.85, 0.70), "dur": 2.0 },
		{ "path": "StoneArea/Stone3", "prop": "modulate", "to": Color(0.75, 0.85, 0.70), "dur": 2.0 },
		{ "path": "RestorationEffects/Flower1", "prop": "modulate:a", "to": 1.0, "dur": 1.5 },
		{ "path": "RestorationEffects/Flower2", "prop": "modulate:a", "to": 1.0, "dur": 1.5 },
		{ "path": "RestorationEffects/Flower3", "prop": "modulate:a", "to": 1.0, "dur": 1.5 },
	],
}

func _ready() -> void:
	EventBus.on_heart_tree_level_updated.connect(_on_heart_tree_level_up)

func register_world(node: Node2D) -> void:
	world = node
	var current_level = HeartTreeManager.level
	_applied_up_to = 1
	# Apply existing thresholds instantly on load (no tweens)
	for threshold_level in THRESHOLDS:
		if threshold_level <= current_level:
			_apply_level_instant(threshold_level)
	_applied_up_to = current_level

func get_restoration_level() -> int:
	return _applied_up_to

func _on_heart_tree_level_up(level: int) -> void:
	if not world or level <= _applied_up_to:
		_applied_up_to = level
		return
	for threshold_level in THRESHOLDS:
		if threshold_level > _applied_up_to and threshold_level <= level:
			_apply_level(threshold_level)
	_applied_up_to = level

func _apply_level(level: int) -> void:
	var actions = THRESHOLDS.get(level, [])
	for a in actions:
		_apply_action(a, true)

func _apply_level_instant(level: int) -> void:
	var actions = THRESHOLDS.get(level, [])
	for a in actions:
		_apply_action(a, false)

func _apply_action(a: Dictionary, use_tween: bool) -> void:
	var node = _find_node(a.path)
	if not node:
		return
	var prop = a.get("prop", "")
	var to_val = a.get("to")
	var dur = a.get("dur", 1.0)
	if prop.is_empty() or to_val == null:
		return
	if not use_tween or dur <= 0.0:
		node.set(prop, to_val)
	else:
		var twn = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_SINE)
		twn.tween_property(node, prop, to_val, dur)

func _find_node(path: String) -> Node:
	if not world:
		return null
	return world.get_node_or_null(path)
