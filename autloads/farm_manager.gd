extends Node

var farm_plots: Array = []

func _ready() -> void:
	EventBus.on_plant_planted.connect(_on_plant_planted)
	EventBus.on_plant_growth_complete.connect(_on_growth_complete)
	EventBus.on_plant_harvested.connect(_on_harvested)

func register_plot(plot) -> void:
	if not plot in farm_plots:
		farm_plots.append(plot)

func get_plots() -> Array:
	return farm_plots.duplicate()

func _on_plant_planted(_plot, data) -> void:
	print("[FarmManager] Planted ", data.display_name)

func _on_growth_complete(_plot) -> void:
	print("[FarmManager] Growth complete")

func _on_harvested(_plot, reward: int) -> void:
	print("[FarmManager] Harvested, reward: ", reward)
