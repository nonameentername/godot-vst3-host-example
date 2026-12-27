extends Node2D

var vitalium: AudioPluginHostInstance


func _ready():
	AudioPluginHostServer.plugin_ready.connect(_on_plugin_ready)


func _update_volume(value):
	vitalium.set_input_parameter(462, value)


func _update_unison_voices(value):
	vitalium.set_input_parameter(396, value)


func _on_plugin_ready(_name):
	vitalium = AudioPluginHostServer.get_instance(_name)
	if vitalium == null:
		return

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
