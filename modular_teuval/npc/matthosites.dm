// Brigand NPCs. Like highwaymen, but with a bit more variety in terms of skill/equipment. 

GLOBAL_LIST_INIT(brigand_aggro, world.file2list("strings/rt/highwaymanaggrolines.txt"))

/mob/living/carbon/human/species/human/northern/matthosite
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 3 SECONDS
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list()
	var/is_silent = FALSE /// Determines whether or not we will scream our funny lines at people.

/mob/living/carbon/human/species/human/northern/matthosite/ambush
	aggressive = 1
	mode = NPC_AI_IDLE
	wander = FALSE

/mob/living/carbon/human/species/human/northern/matthosite/retaliate(mob/living/L)
	var/newtarg = target
	.=..()
	if(target)
		aggressive=1
		wander = TRUE
		if(!is_silent && target != newtarg)
			say(pick(GLOB.highwayman_aggro))
			linepoint(target)

/mob/living/carbon/human/species/human/northern/matthosite/should_target(mob/living/L)
	if(L.stat != CONSCIOUS)
		return FALSE
	. = ..()

/mob/living/carbon/human/species/human/northern/matthosite/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)
	is_silent = TRUE


/mob/living/carbon/human/species/human/northern/matthosite/after_creation()
	..()
	job = "Free-Peasant"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/matthosite)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 30 // 50% More than goblin

/mob/living/carbon/human/species/human/northern/matthosite/npc_idle()
	if(m_intent == MOVE_INTENT_SNEAK)
		return
	if(world.time < next_idle)
		return
	next_idle = world.time + rand(30, 70)
	if((mobility_flags & MOBILITY_MOVE) && isturf(loc) && wander)
		if(prob(20))
			var/turf/T = get_step(loc,pick(GLOB.cardinals))
			if(!istype(T, /turf/open/transparent/openspace))
				Move(T)
		else
			face_atom(get_step(src,pick(GLOB.cardinals)))
	if(!wander && prob(10))
		face_atom(get_step(src,pick(GLOB.cardinals)))

/mob/living/carbon/human/species/human/northern/matthosite/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/matthosite/pre_equip(mob/living/carbon/human/H)
	mask = /obj/item/clothing/mask/rogue/ragmask/purple
	if(prob(50))
		wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	if(prob(50))
		armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	else 
	    armor = /obj/item/clothing/suit/roguetown/armor/chainmail/iron
	if(prob(50))
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/light
	else
		shirt = /obj/item/clothing/suit/roguetown/shirt/undershirt/vagrant
	pants = /obj/item/clothing/under/roguetown/trou/leather
	if(prob(70))
		neck = /obj/item/clothing/neck/roguetown/coif/padded
	else
		neck = null
	if(prob(10))
		cloak = /obj/item/clothing/cloak/stabard/purple
	else
		neck = null
	if(prob(67))
		gloves = /obj/item/clothing/gloves/roguetown/leather
	else
		gloves = null
	belt = /obj/item/storage/belt/rogue/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots
	switch(rand(1,3))
		if(1)
			head = /obj/item/clothing/head/roguetown/helmet/kettle/iron
		if(2)
			head = /obj/item/clothing/head/roguetown/helmet/leather
		if(3)
			head = /obj/item/clothing/head/roguetown/helmet/sallet/iron
	if(prob(5))
		beltl = /obj/item/storage/belt/rogue/pouch/medicine
	switch(rand(1, 100))
		if(1 to 25)
			beltr = /obj/item/storage/belt/rogue/pouch/coins/poor/
		if (26 to 100)
			beltr = null
	H.STASTR = 10
	H.STASPD = 8
	H.STACON = 10
	H.STAWIL = 10
	H.STAPER = 8
	H.STAINT = 7
	switch(rand(1, 5))
		if(1)
			r_hand = /obj/item/rogueweapon/pick/militia
			l_hand = /obj/item/rogueweapon/shield/wood
		if(2)
			r_hand = /obj/item/rogueweapon/spear/militia
		if(3)
			r_hand = /obj/item/rogueweapon/flail/militia
			l_hand = /obj/item/rogueweapon/shield/wood
		if(4)
			r_hand = /obj/item/rogueweapon/flail/peasantwarflail
		if(5)	
			r_hand = /obj/item/rogueweapon/sword/falchion/militia
			l_hand = /obj/item/rogueweapon/shield/wood
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.facial_hair_color = H.hair_color
	if(H.gender == FEMALE)
		H.hairstyle =  "Messy (Rogue)"
	else
		H.hairstyle = "Messy"
		H.facial_hairstyle = "Beard (Manly)"
	H.adjust_skillrank(/datum/skill/combat/polearms, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 2, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 2, TRUE) // Trash mobs, untrained.
	H.adjust_skillrank(/datum/skill/combat/wrestling, 2, TRUE)
	H.adjust_skillrank(/datum/skill/labor/mining, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 2, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 2, TRUE)


// Brigand NPCs. Like highwaymen, but with a bit more variety in terms of skill/equipment. 


/mob/living/carbon/human/species/human/northern/matthosite/med
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 3 SECONDS
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list()

	smart_combatant = TRUE


/mob/living/carbon/human/species/human/northern/matthosite/med/ambush
	aggressive = 1
	mode = NPC_AI_IDLE
	wander = FALSE

/mob/living/carbon/human/species/human/northern/matthosite/med/after_creation()
	..()
	job = "Free-Man"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/matthosite/med)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 40 // 50% More than goblin

/mob/living/carbon/human/species/human/northern/matthosite/med/npc_idle()
	if(m_intent == MOVE_INTENT_SNEAK)
		return
	if(world.time < next_idle)
		return
	next_idle = world.time + rand(30, 70)
	if((mobility_flags & MOBILITY_MOVE) && isturf(loc) && wander)
		if(prob(20))
			var/turf/T = get_step(loc,pick(GLOB.cardinals))
			if(!istype(T, /turf/open/transparent/openspace))
				Move(T)
		else
			face_atom(get_step(src,pick(GLOB.cardinals)))
	if(!wander && prob(10))
		face_atom(get_step(src,pick(GLOB.cardinals)))

/mob/living/carbon/human/species/human/northern/matthosite/med/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/matthosite/med/pre_equip(mob/living/carbon/human/H)
	mask = /obj/item/clothing/mask/rogue/ragmask/purple
	switch(rand(1,5))
		if(1)
			neck = /obj/item/clothing/neck/roguetown/bevor/iron
		if(2)
			neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
		if(3)
			neck = /obj/item/clothing/neck/roguetown/chaincoif/full
		if(4)	
			neck = /obj/item/clothing/neck/roguetown/chaincoif/iron
		if(5)
			neck = /obj/item/clothing/neck/roguetown/gorget
	head = /obj/item/clothing/head/roguetown/helmet/sallet/visored/iron
	if(prob(50))
		wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	else
		wrists = /obj/item/clothing/wrists/roguetown/splintarms/iron
	cloak = /obj/item/clothing/cloak/stabard/purple
	switch(rand(1, 10))
		if(1 to 2)
			armor = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/iron
		if(3 to 5)
			armor = /obj/item/clothing/suit/roguetown/armor/plate/half/iron
		if(6 to 8)
			armor = /obj/item/clothing/suit/roguetown/armor/brigandine
		if(9 to 10)
			armor = /obj/item/clothing/suit/roguetown/armor/plate/iron
	switch(rand(1, 3))
		if(1)
			pants = /obj/item/clothing/under/roguetown/splintlegs/iron
		if(2)
			pants = /obj/item/clothing/under/roguetown/chainlegs/iron
		if(3)
			pants = /obj/item/clothing/under/roguetown/splintlegs
	if(prob(10))
		gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	else
		gloves = /obj/item/clothing/gloves/roguetown/gauntlets/iron
	if(prob(10))
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson
	else
		shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/black
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	belt = /obj/item/storage/belt/rogue/leather/black
	if(prob(20))
		beltl = /obj/item/storage/belt/rogue/pouch/medicine
	switch(rand(1, 100))
		if(1 to 50)
			beltr = null
		if (51 to 85)
			beltr = /obj/item/storage/belt/rogue/pouch/coins/mid/
		if (86 to 95)
			beltr = /obj/item/storage/belt/rogue/pouch/coins/rich/
		if (96 to 100)
			beltr = /obj/item/storage/belt/rogue/pouch/treasure/lucky
	if(prob(10))
		id = /obj/item/clothing/ring/gold
	else
		id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios
	H.STASTR = rand(9, 11, 13)
	H.STASPD = rand(8, 12)
	H.STACON = rand(11, 13, 14)
	H.STAWIL = 12
	H.STAPER = 10
	H.STAINT = rand(10, 11, 12)
	switch(rand(1, 10))
		if(1 to 4)
			r_hand = /obj/item/rogueweapon/pick/militia/steel
			l_hand = /obj/item/rogueweapon/shield/iron
		if(5 to 6)
			r_hand = /obj/item/rogueweapon/sword/sabre/iron
			l_hand = /obj/item/rogueweapon/shield/iron
		if(7 to 8)
			r_hand = /obj/item/rogueweapon/mace
			l_hand = /obj/item/rogueweapon/shield/iron
		if(9)
			r_hand = /obj/item/rogueweapon/flail/sflail
			l_hand = /obj/item/rogueweapon/shield/iron
		if(10)	
			r_hand = /obj/item/rogueweapon/mace/warhammer
			l_hand = /obj/item/rogueweapon/shield/iron
	

/mob/living/carbon/human/species/human/northern/brigand/high
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 3 SECONDS
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list(
		/datum/rmb_intent/feint,\
		/datum/rmb_intent/aimed,\
		/datum/rmb_intent/strong,\
		/datum/rmb_intent/riposte,\
		/datum/rmb_intent/weak
	)


	//We're slightly smarter bandits than the peasant militia. 
	smart_combatant = TRUE


/mob/living/carbon/human/species/human/northern/brigand/high/ambush
	aggressive = 1
	mode = NPC_AI_IDLE
	wander = FALSE
