extends Node

signal on_player_created

signal on_inventory_used_item(item: ItemData)

signal on_dialogue_started(data: DialogueData)
signal on_dialogue_finished

signal on_quest_progress_updated(quest_id: String, amount: int)

signal on_life_essence_updated(amount: float)
signal on_heart_tree_level_updated(level: int)

signal on_interaction_started
signal on_interaction_finished
