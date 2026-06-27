extends Node

var life_essence: float = 0.0

# Deprecated — kept so disabled systems don't error
#   GameData uses: inventory.gd, equipment_panel.gd
#   coins used by: shop_panel.gd, skill_button.gd, inventory_panel.gd
#   skill_slots used by: equipped_skill_button.gd
var equipment: Dictionary[String, EquipData] = {
	"helmet": null,
	"body": null,
	"legs": null,
	"weapon": null,
	"ring": null,
}

var skill_slots: Array[SkillData] = [null, null, null, null]

var coins: float = 500.0
