extends Control
@onready var bleh = $AudioStreamPlayer

func _ready() -> void:
	$CenterContainer/Author.hide()
	$CenterContainer/Xdxdxd.hide()
	$CenterContainer/IconColor.hide()
	$Engine.hide()
	$CenterContainer/Author.set_anchors_and_offsets_preset(Control.PRESET_CENTER)

	await get_tree().create_timer(1.0).timeout
	
	bleh.play()

	$CenterContainer/Author.show()
	$CenterContainer/Xdxdxd.show()
	$Engine.show()
	$CenterContainer/IconColor.show()
	
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://Main.tscn")
	
func _process(delta: float) -> void:
	pass
