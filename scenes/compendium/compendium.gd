extends Node2D

var data: ItemsData = load("res://data/items_data/items_data.tres")

@export var items_atlas: AtlasTexture

func _ready() -> void:
	for i in data.items.size():
		var icon = items_atlas.duplicate()
		icon.region = data.get_item_icons_rect(i)
		$ItemsList.add_item(str(i) + ': ' + data.get_item_text(i), icon)
	for i in data.props.size():
		$PropsList.add_item(str(i) + ': ' + data.get_props_text(i))
	for i in data.prefix.size():
		$PrefixList.add_item(str(i) + ': ' + data.get_prefix_text(i))
	for i in data.rarity.size():
		$RarityList.add_item(str(i) + ': ' + data.get_rarity_text(i))
	$Button.connect('pressed', Callable(close))

func close():
	visible = false
