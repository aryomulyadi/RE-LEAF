extends State
class_name PlayerState

var player: Luma

func _ready() -> void:
	await owner.ready
	player = owner as Luma
