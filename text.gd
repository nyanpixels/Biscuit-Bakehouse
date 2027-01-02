extends Label

var available_recipes = Global.recipes.duplicate()

func random_int(min_int, max_int):
	return randi_range(min_int, max_int)

### prevents same recipe from being picked twice
func pick_recipe():
	var selected_recipe = available_recipes.pick_random()
	available_recipes.erase(selected_recipe)
	return selected_recipe

### decides if order's recipe name should be plural
func make_order(amt, recipe):
	if "!" in recipe:
		recipe = recipe.left(-1)
	elif amt > 1:
		# make plural
		recipe += "s"
	return "%d %s" % [amt, recipe]

### joins orders
func order():
	available_recipes = Global.recipes.duplicate()
	var items : Array[String] = ["Hello! Can I get ", make_order(random_int(1,3), pick_recipe())]
	var item_count = random_int(1, 5)
	if item_count !=1:
		if item_count > 2:
			while item_count != 1:
				for i in item_count - 1:
					items.append_array([", ", make_order(random_int(1,3), pick_recipe())])
			items.append_array([", and ", make_order(random_int(1,3), pick_recipe())])
		else:
			items.append_array([" and ", make_order(random_int(1,3), pick_recipe())])
	items.append("?")
	return ("".join(items))

### animates final order
func type_order() -> void:
	text = order()

### When entering scene
func _ready() -> void:
	pass

### When textbox appears, start typing the order
func _on_textbox_start_order() -> void:
	type_order()
