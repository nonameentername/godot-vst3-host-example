extends Node2D

var vitalium: Vst3Instance


func _ready():
	Vst3Server.vst3_ready.connect(_on_vst3_ready)


func _update_volume(value):
	vitalium.send_input_parameter_channel(462, value)


func _update_unison_voices(value):
	vitalium.send_input_parameter_channel(396, value)


func _on_vst3_ready(_name):
	vitalium = Vst3Server.get_instance(_name)

	_update_volume(1)

	vitalium.note_on(0, 0, 64, 64)

	var tween = get_tree().create_tween()
	tween.parallel().tween_method(_update_volume, 1.0, 0.0, 4.0)
	tween.parallel().tween_method(_update_unison_voices, 0.0, 1.0, 4.0)

	await get_tree().create_timer(4.0).timeout

	vitalium.note_off(0, 0, 64)

	await get_tree().create_timer(1.0).timeout
	_update_volume(1)
	_update_unison_voices(0)

	vitalium.note_on(0, 0, 60, 64)

	await get_tree().create_timer(0.2).timeout

	vitalium.note_on(0, 0, 64, 64)

	await get_tree().create_timer(0.2).timeout

	vitalium.note_on(0, 0, 67, 64)

	await get_tree().create_timer(2.0).timeout

	vitalium.note_off(0, 0, 60)
	vitalium.note_off(0, 0, 64)
	vitalium.note_off(0, 0, 67)
