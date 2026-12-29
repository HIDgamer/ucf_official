/datum/chemical_reaction/dough
	name = "Dough"
	id = "dough"
	result = null
	required_reagents = list("water" = 10, "flour" = 15)
	result_amount = 1

/datum/chemical_reaction/dough/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/dough(location)

/datum/chemical_reaction/cakebatter
	name = "Cake Batter"
	id = "cakebatter"
	result = null
	required_reagents = list("egg" = 18, "flour" = 15, "sugar" = 5)
	result_amount = 1

/datum/chemical_reaction/cakebatter/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/cakebatter(location)

/datum/chemical_reaction/cakebatter_vegan
	name = "Vegan Cake Batter"
	id = "cakebatter_vegan"
	result = null
	required_reagents = list("soymilk" = 15, "flour" = 15, "sugar" = 5)
	result_amount = 1

/datum/chemical_reaction/cakebatter_vegan/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/cakebatter(location)

/datum/chemical_reaction/galley_rice
	name = "Soaked Rice"
	id = "galley_rice"
	result = null
	required_reagents = list("rice" = 10, "water" = 10)
	result_amount = 1

/datum/chemical_reaction/galley_rice/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/uncooked_rice(location)

/datum/chemical_reaction/mozzarella
	name = "Mozzarella"
	id = "mozzarella"
	result = null
	required_reagents = list("milk" = 10, "cream" = 10)
	required_catalysts = list("enzyme" = 1)
	result_amount = 1

/datum/chemical_reaction/mozzarella/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/cheese/mozzarella(location)

/datum/chemical_reaction/curd_cheese
	name = "Curd Cheese"
	id = "curd_cheese"
	result = null
	required_reagents = list("milk" = 15, "vinegar" = 5, "cream" = 5)
	result_amount = 1

/datum/chemical_reaction/curd_cheese/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/cheese/curd_cheese(location)

/datum/chemical_reaction/chocolate_bar
	name = "Chocolate Bar"
	id = "chocolate_bar"
	result = null
	required_reagents = list("milk" = 5, "coco" = 5, "sugar" = 5)
	result_amount = 1

/datum/chemical_reaction/chocolate_bar/on_reaction(datum/reagents/holder, created_volume)
	var/location = get_turf(holder.my_atom)
	for(var/i in 1 to created_volume)
		new /obj/item/food/chocolatebar(location)

/datum/chemical_reaction/vinegar
	name = "Vinegar"
	id = "vinegar"
	result = "vinegar"
	required_reagents = list("wine" = 5, "water" = 5, "sugar" = 5)
	result_amount = 25
