extends Node2D

class_name Unit

var data: ItemsData = load("res://data/items_data/items_data.tres")
#var dataLo: ItemsData = load("res://data/items_data/items_data.tres")
@export var target: Unit
@export var unit_name = 'Unit'
@export var is_enemy = false

@export var unit_animation: SpriteFrames

@export var stats = {
	hp = 100,
}

@export var item = 0
@export var props = [0, 1, 4]
@export var quality_props = [ 3, 0, -3 ]
@export var rarity = 1
@export var prefix = 3

func _ready() -> void:
	update_ui()
	$UnitName.text = unit_name
	if unit_animation: $UnitSprite.sprite_frames = unit_animation
	$UnitSprite.play('idle')
	if (is_enemy):
		$UnitSprite.flip_h = true
		$ItemSprite.offset = Vector2(-150, 0)
		$ItemSprite.flip_h = true

func update_ui():
	$ProgressBar.value = stats.hp
	$VBoxContainer/Points.text = 'Очки: ' + str(data.calc_points(self))
	$VBoxContainer/Item.text = data.get_full_item_text(rarity, item, prefix)
	$VBoxContainer/Props.text = data.get_props_array_text(self)
	#$ItemSprite.texture = load("res://assets/Magic Weapon/0" + data.get_item_icon(item)+ ".png")
	$ItemSprite.region_rect = data.get_item_icons_rect(item)
	

func on_take(damage: int):
	stats.hp = stats.hp - damage
	update_ui()

func reset_unit():
	stats.hp = 100
	quality_props = [ 0 ]
	props =[ 0 ]
	item = 0
	prefix = 0
	rarity = 0
	update_ui()

func _on_battle_new_game_started() -> void:
	reset_unit()

func _on_battle_battle_started() -> void:
	on_take(data.calc_points(target))


func _on_reward_reward_chosen(reward: Variant) -> void:
	match reward.type:
		'props':
			props.push_front(reward.value)
			quality_props.push_front(reward.quality_props)
		'items': item = reward.value
		_: self[reward.type] = reward.value
	update_ui()


func _on_battle_enemy_reward_added(reward: Variant) -> void:
	_on_reward_reward_chosen(reward)
	pass # Replace with function body.
