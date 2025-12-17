extends Node2D

signal new_game_started
signal battle_started
signal rewards_generated(rewards)
signal enemy_reward_added(reward)

var data: ItemsData = load("res://data/items_data/items_data.tres")

@export var REWARDS_COUNT = 3

var turn = 1


func _ready() -> void:
	print('Hello world', turn)
	$NewGame.connect("pressed", on_new_game)
	$Battle.connect("pressed", on_battle)
	on_new_game()
	
func update_ui():
	$Turn.text = 'Ход: ' + str(turn)

func on_new_game():
	print('on new game')
	turn = 1
	update_ui()
	new_game_started.emit()
	rewards_generated.emit( generate_rewards_data())

func on_battle():
	turn = turn + 1
	update_ui()
	battle_started.emit()
	rewards_generated.emit( generate_rewards_data())
	enemy_reward_added.emit(generate_rewards_data()[0])

func generate_rewards_data():
	var types = ['items', 'rarity', 'props', 'prefix']
	var current_type = types.pick_random()
	var result = []
	for i in REWARDS_COUNT:
		result.push_front({type = current_type, value = randi_range(0, data[current_type].size() - 1), quality_props = randi_range(-3, 3)})
	return result


func _on_reward_reward_chosen(reward: Variant) -> void:
	on_battle()
	print('todo enemy reward', reward)
	pass # Replace with function body.
