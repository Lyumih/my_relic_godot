extends Node2D

var data: ItemsData = load("res://data/items_data/items_data.tres")

signal reward_chosen(reward)

var rewards_data = []
	
func get_text_reward(reward):
	return data.get_type_name(reward.type) + '\n' + data.get_text_by_type(reward.value, reward.type) + ' ' + str(reward.value)
	
func _ready() -> void:
	#for i in $RewardContainer.get_child_count():
		#$RewardContainer.get_child(i).connect('pressed', on_choose_reward.bind(i))
	$RewardButton.hide()
	for i in range(3):
		var button = $RewardButton.duplicate()
		button.icon = button.icon.duplicate()
		button.connect('pressed', Callable(self, "on_choose_reward").bind(i))
		button.show()
		$RewardContainer.add_child(button)

func _on_battle_rewards_generated(rewards: Variant) -> void:
	print('REWARD', rewards)
	rewards_data = rewards
	for i in rewards.size():
		var reward_button = $RewardContainer.get_child(i) as Button
		if (reward_button):
			reward_button.text = get_text_reward(rewards[i])
			var icon = reward_button.icon as AtlasTexture
			if (icon):
				if (rewards[i].type == 'items'):
					icon.region = data.get_item_icons_rect(rewards[i].value)
				else:
					icon.region = data.get_props_icon_rect(rewards[i].value)
			print('RECT ', data.get_item_icons_rect(rewards[i].value), reward_button.icon.region, icon.region)
					
		
func on_choose_reward(index):
	print('on_choose_reward', rewards_data[index])
	reward_chosen.emit(rewards_data[index])
