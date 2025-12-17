extends Resource
class_name ItemsData

## Локализация типов данны
var type_names = {
	props = 'Влияние',
	items = 'Предмет',
	rarity = 'Редкость',
	prefix = 'Префикс'
}

## Имена предметов
@export var items = ["Меч", "Катана", "Пика", "Алебарда", "Копьё", "Лук", "Пистолет", "Мушкет", "Дротик", "Пушка"]

## Иконки предметов
#@export var item_icons = ["26", "77", "123", "120", "129", "06", "07", "08", "09", "10"]

## Иконки предметов rect
@export var item_icons_rect = [Rect2(8, 196, 52, 52), Rect2(68, 836, 56, 56), Rect2(452, 4, 56, 56), Rect2(580, 1092, 52, 56), Rect2(388, 196, 56, 56),
	Rect2(900, 260, 56, 56), Rect2(1688, 452, 56, 56), Rect2(1284, 580, 56, 56), Rect2(1544, 204, 44, 44), Rect2(1540, 536, 28, 24)]
	
@export var item_props_rect = [Rect2(908, 644, 40, 56)]

## Имена свойств (влияний)
@export var props = ["Атака", "Здоровье", "Защита","Вампиризм","Крит. удар","Крит. шанс","Уклонение","Скорость","Шанс оглушения","Отражение"]

## Имена редкости
@export var rarity = ["Хлам", "Бедный", "Обычный", "Необычный", "Редкий", "Мифический", "Легендарный", "Древний", "Уникальный", "Божественный"]

## Имена префиксов
@export var prefix = ["Обычный", "Кленовый", "Красивый", "Жестокий", "Острый", "Безупречный", "Ржавый", "Треснутый", "Королевский", "Богатый"]

@export_category('Предметы на Свойства. Меч ~ Атака = 5')
## Значение предметов на свойства (влияния). Меч ~ Атака = 5
## items.propsValues[self.props[i]][self.item]
@export var props_values = [  
	[ 5, 5, 4, 4, 4, 6, 8, 6, 3, 10 ],
	[ 6, 4, 4, 4, 5, 3, 4, 4, 2, 6 ],
	[ 7, 5, 8, 8, 8, 3, 3, 4, 1, 3 ],
	[ 5, 5, 5, 4, 4, 2, 0, 1, 0, 1 ],
	[ 4, 6, 3, 3, 6, 7, 7, 5, 10, 7 ],
	[ 5, 6, 4, 4, 7, 7, 7, 5, 8, 4 ],
	[ 5, 8, 5, 5, 6, 3, 5, 4, 7, 2 ],
	[ 6, 8, 4, 4, 6, 7, 8, 5, 9, 3 ],
	[ 4, 3, 3, 6, 5, 6, 3, 6, 3, 7 ],
	[ 6, 8, 4, 5, 4, 2, 2, 6, 1, 2 ],
]


@export_category('Префиксов на Свойства. Кровавый ~ Атака = 3')
## Значение префиксов на свойства (влияние). Кровавый ~ Атака = 3
## items.prefixPropsValues[self.props[i]][self.prefix]
@export var prefix_props_values = [
  [ 0, 1, 0, 3, 3, 4, -2, -1, 1, 0 ],
  [ 0, 2, 0, -1, 0, 1, 0, 0, 0, 1 ],
  [ 0, 2, 1, 1, 1, 2, 0, -1, 2, 2 ],
  [ 0, 0, 0, 3, 3, 2, 1, 1, 2, 0 ],
  [ 0, 2, 0, 2, 3, 3, -1, -1, 2, 2 ],
  [ 0, 2, 0, 2, 2, 3, -1, -1, 2, 0 ],
  [ 0, 1, 2, 0, 0, 1, 1, 1, 1, 4 ],
  [ 0, 1, 0, 1, 0, 2, 2, 2, -1, -1 ],
  [ 0, 2, 1, 2, 0, 1, 3, 2, 0, 0 ],
  [ 0, 0, 3, 1, 0, 1, 4, 4, 1, 3 ],
]

func get_quality_prop_text(index: int, array):
	return from_array(index, array, '-')

## Безопасно возвращает имя текущего предмета по индексу. Катана (1)
func get_item_text(index: int):
	return from_array(index, items, '-')
	
func get_rarity_text(index: int):
	return from_array(index, rarity, '-')

func get_prefix_text(index: int):
	return from_array(index, prefix, '-')

func get_props_text(index: int):
	return from_array(index, props, '-')
	
func get_type_name(type: String) -> String:
	return type_names[type]

## Динамечиски возвращает Значение в зависимости от типа
func get_text_by_type(index: int, type: String) -> String:
	match type:
		'rarity': return get_rarity_text(index)
		'items': return get_item_text(index)
		'prefix': return get_prefix_text(index)
		'props': return get_props_text(index)
		_: return 'default' + ' type' + type
		
## получает rect Region текущего оружия или по умолчанию 
func get_item_icons_rect(item:int):
	if item < item_icons_rect.size():
		return item_icons_rect[item]
	else: 
		return Rect2(1412, 68, 56, 56)
		
## получает rect Region текущего свойста или по умолчанию 
func get_props_icon_rect(prop: int):
	if prop < props.size():
		return item_props_rect[0]
	else: 
		return Rect2(1412, 68, 56, 56)
		
## Возвращает полное описание предмета: Обычный Меч [Хлам 1]
func get_full_item_text(rarity_index, item, prefix_index):
	return get_prefix_text(prefix_index) + ' ' + get_item_text(item) + ' [' + get_rarity_text(rarity_index) + ' ' + str(rarity_index) + ']'

## Безоасно получить элемент по массиву с условием по умолчанию
func from_array(index: int, array, defaultValue = ''):
	if index < array.size():
		return str(array[index])
	else: 
		return defaultValue

## Возвращает значение свойства в пересчёте на префикс.
func get_prop_prefix_value(unit: Unit, prop_index):
	#return 12
	return props_values[unit.props[prop_index]][unit.item] + prefix_props_values[unit.props[prop_index]][unit.prefix]

## Получить текст с отображением всех свойств. Атака: 5 (8) 3
func get_props_array_text(unit: Unit):
	var result = ''
	for prop_index in unit.props.size():
		result = result + get_props_text(prop_index) + ': ' + str(props_values[prop_index][unit.item]) +' ('+ str(get_prop_prefix_value(unit, prop_index)) + ') ' + get_quality_prop_text(prop_index, unit.quality_props) + '\n'
	return result

## Возвращает суммарное значение свойств в пересчёте на префикс и качество свойств
func calc_props_prefix_values(unit: Unit):
	var result = 0
	for i in unit.props.size():
		var quality_props = unit.quality_props[i]
		result = result + props_values[unit.props[i]][unit.item] + prefix_props_values[unit.props[i]][unit.prefix] + quality_props
	return result
	
## Возвращает суммарное значение свойств с пересчётам на редкость
func calc_points(unit: Unit):
	return calc_props_prefix_values(unit) * (1 + unit.rarity / 10.0)
