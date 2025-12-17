extends Node2D
#var compendium_instance: Node2D = null

func _ready() -> void:
	print('Main ready')

func _on_compemdium_button_pressed() -> void:
	$Compendium.visible = true
	
	#self.visible = false
	#get_tree().change_scene_to_file("res://scenes/compendium/compendium.tscn")
	
	### Проверяем, не добавлен ли уже compendium
	#if compendium_instance == null:
		## Загружаем и добавляем сцену compendium как дочерний узел
		#compendium_instance = compendium_scene.instantiate()
		#get_tree().root.add_child(compendium_scene)
	#else:
		## Если уже добавлен, просто показываем его
		#compendium_instance.visible = true
