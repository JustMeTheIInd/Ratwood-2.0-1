/mob/living/carbon/human/species/human/northern/psydonite
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 30
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list(
		/datum/rmb_intent/feint,\
		/datum/rmb_intent/aimed,\
		/datum/rmb_intent/strong,\
		/datum/rmb_intent/riposte,\
		/datum/rmb_intent/weak
	)
	var/is_silent = TRUE /// Determines whether or not we will scream our funny lines at people.


/mob/living/carbon/human/species/human/northern/psydonite/retaliate(mob/living/L)
	var/newtarg = target
	.=..()
	if(target)
		aggressive=1
		wander = TRUE
		if(!is_silent && target != newtarg)
			say(pick(GLOB.highwayman_aggro))
			linepoint(target)

/mob/living/carbon/human/species/human/northern/psydonite/should_target(mob/living/L)
	if(L.stat != CONSCIOUS)
		return FALSE
	. = ..()

/mob/living/carbon/human/species/human/northern/psydonite/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)
	is_silent = TRUE

/mob/living/carbon/human/species/human/northern/psydonite/after_creation()
	..()
	job = "Orthodoxist Initiate"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_PSYDONIAN_GRIT, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/psydonite)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()

/mob/living/carbon/human/species/human/northern/psydonite/npc_idle()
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

/mob/living/carbon/human/species/human/northern/psydonite/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/psydonite/pre_equip(mob/living/carbon/human/H)
	if(prob(75))
		mask = /obj/item/clothing/head/roguetown/roguehood/psydon
	else if(prob(25))
		mask = /obj/item/clothing/mask/rogue/sack/psy
	if(prob(50))		
		neck = /obj/item/clothing/neck/roguetown/coif
	else if(prob(50))
		neck = /obj/item/clothing/neck/roguetown/bevor/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	gloves = /obj/item/clothing/gloves/roguetown/otavan/psygloves
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/councillor // black colored normal gambeson.
	cloak = /obj/item/clothing/cloak/psydontabard
	if(prob(33))
		armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	else if(prob(33))	
		armor = /obj/item/clothing/suit/roguetown/armor/plate/half/iron
	else if(prob(33))
		armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	else if(prob(1))
		armor = /obj/item/clothing/suit/roguetown/armor/plate/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	pants = /obj/item/clothing/under/roguetown/chainlegs/iron
	belt = /obj/item/storage/belt/rogue/leather/black
	H.STASTR = 10
	H.STASPD = 8
	H.STACON = 12
	H.STAWIL = 12
	H.STAPER = 9
	H.STAINT = 8
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.facial_hair_color = H.hair_color
	if(H.gender == FEMALE)
		H.hairstyle =  "Messy (Rogue)"
	else
		H.hairstyle = "Messy"
		H.facial_hairstyle = "Beard (Manly)"
	H.adjust_skillrank(/datum/skill/combat/polearms, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	if(prob(50))
		r_hand = /obj/item/rogueweapon/mace/cudgel/psy/old
	if(prob(25))
		r_hand = /obj/item/rogueweapon/stoneaxe/battle/psyaxe/old
		l_hand = /obj/item/rogueweapon/shield/tower
	if(prob(25))
		r_hand = /obj/item/rogueweapon/whip
	if(prob(25))
		r_hand = /obj/item/rogueweapon/flail/sflail/psyflail/old




/mob/living/carbon/human/species/human/northern/psydonite/high
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 30
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list(
		/datum/rmb_intent/feint,\
		/datum/rmb_intent/aimed,\
		/datum/rmb_intent/strong,\
		/datum/rmb_intent/riposte,\
		/datum/rmb_intent/weak
	)

/mob/living/carbon/human/species/human/northern/psydonite/med/after_creation()
	..()
	job = "Orthodoxist-At-Arms"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_PSYDONIAN_GRIT, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/psydonite)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()

/mob/living/carbon/human/species/human/northern/psydonite/med/npc_idle()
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

/mob/living/carbon/human/species/human/northern/psydonite/med/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/psydonite/med/pre_equip(mob/living/carbon/human/H)
	mask = /obj/item/clothing/mask/rogue/facemask/psydonmask
	if(prob(50))
		neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	else 
		neck = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/chain/psydon
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/inq // same as otavan gambeson, which is the same as a normal, padded gambeson.
	cloak = /obj/item/clothing/cloak/psydontabard
	if(prob(40))
		armor = /obj/item/clothing/suit/roguetown/armor/plate/half
	else
		armor = /obj/item/clothing/suit/roguetown/armor/plate/half/fluted
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan/inqboots
	pants = /obj/item/clothing/under/roguetown/chainlegs
	belt = /obj/item/storage/belt/rogue/leather/black
	H.STASTR = 12
	H.STASPD = 10
	H.STACON = 14
	H.STAWIL = 14
	H.STAPER = 11
	H.STAINT = 10
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.facial_hair_color = H.hair_color
	if(H.gender == FEMALE)
		H.hairstyle =  "Messy (Rogue)"
	else
		H.hairstyle = "Messy"
		H.facial_hairstyle = "Beard (Manly)"
	H.adjust_skillrank(/datum/skill/combat/polearms, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	if(prob(33))
		r_hand = /obj/item/rogueweapon/spear/psyspear/old
	if(prob(16))
		r_hand = /obj/item/rogueweapon/stoneaxe/battle/psyaxe/old
		l_hand = /obj/item/rogueweapon/shield/iron
	if(prob(15))
		r_hand = /obj/item/rogueweapon/whip/psywhip_lesser/old
		l_hand = /obj/item/rogueweapon/shield/iron
	if(prob(33))
		r_hand = /obj/item/rogueweapon/sword/long/oldpsysword
		l_hand = /obj/item/rogueweapon/shield/iron


/mob/living/carbon/human/species/human/northern/psydonite/med/after_creation()
	..()
	job = "Orthodoxist-At-Arms"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_PSYDONIAN_GRIT, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/psydonite)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()

/mob/living/carbon/human/species/human/northern/psydonite/med/npc_idle()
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

/mob/living/carbon/human/species/human/northern/psydonite/med/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/psydonite/med/pre_equip(mob/living/carbon/human/H)
	mask = /obj/item/clothing/mask/rogue/facemask/psydonmask
	if(prob(50))
		neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	else 
		neck = /obj/item/clothing/neck/roguetown/chaincoif/full/black
	wrists = /obj/item/clothing/wrists/roguetown/bracers/iron
	gloves = /obj/item/clothing/gloves/roguetown/chain/psydon
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/inq // same as otavan gambeson, which is the same as a normal, padded gambeson.
	cloak = /obj/item/clothing/cloak/psydontabard
	if(prob(50))
		head = /obj/item/clothing/head/roguetown/helmet/heavy/psybucket/old
	if(prob(25))
		head = /obj/item/clothing/head/roguetown/helmet/heavy/psydonbarbute/old
	if(prob(25))
		head = /obj/item/clothing/head/roguetown/helmet/heavy/psysallet/old
	if(prob(40))
		armor = /obj/item/clothing/suit/roguetown/armor/plate/half
	else
		armor = /obj/item/clothing/suit/roguetown/armor/plate/half/fluted
	shoes = /obj/item/clothing/shoes/roguetown/boots/otavan/inqboots
	pants = /obj/item/clothing/under/roguetown/chainlegs
	belt = /obj/item/storage/belt/rogue/leather/black
	H.STASTR = 12
	H.STASPD = 10
	H.STACON = 14
	H.STAWIL = 14
	H.STAPER = 11
	H.STAINT = 10
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.facial_hair_color = H.hair_color
	if(H.gender == FEMALE)
		H.hairstyle =  "Messy (Rogue)"
	else
		H.hairstyle = "Messy"
		H.facial_hairstyle = "Beard (Manly)"
	H.adjust_skillrank(/datum/skill/combat/polearms, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	if(prob(33))
		r_hand = /obj/item/rogueweapon/spear/psyspear/old
	if(prob(16))
		r_hand = /obj/item/rogueweapon/stoneaxe/battle/psyaxe/old
		l_hand = /obj/item/rogueweapon/shield/iron
	if(prob(15))
		r_hand = /obj/item/rogueweapon/whip/psywhip_lesser/old
		l_hand = /obj/item/rogueweapon/shield/iron
	if(prob(33))
		r_hand = /obj/item/rogueweapon/sword/long/oldpsysword
		l_hand = /obj/item/rogueweapon/shield/iron



/mob/living/carbon/human/species/human/northern/psydonite/boss/after_creation()
	..()
	job = "Orthodoxist High Warden"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_PSYDONIAN_GRIT, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRONGKICK, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/psydonite)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()

/mob/living/carbon/human/species/human/northern/psydonite/boss/npc_idle()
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

/datum/outfit/job/roguetown/human/species/human/northern/psydonite/boss/pre_equip(mob/living/carbon/human/H)
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding/inq
	wrists = /obj/item/clothing/wrists/roguetown/bracers/black
	if(prob(50))
		head = /obj/item/clothing/head/roguetown/helmet/heavy/psybucket
	else
		head = /obj/item/clothing/head/roguetown/helmet/heavy/psydonhelm
	gloves = /obj/item/clothing/gloves/roguetown/plate
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/otavan/inq // same as otavan gambeson, which is the same as a normal, padded gambeson.
	cloak = /obj/item/clothing/cloak/psydontabard
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/fluted
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	pants = /obj/item/clothing/under/roguetown/platelegs
	belt = /obj/item/storage/belt/rogue/leather/black
	H.STASTR = 15
	H.STASPD = 8
	H.STACON = 20 // "YOU ARE UP AGAINST THE WALL, AND I AM THE FUCKING WALL!" -- Dozer.
	H.STAWIL = 20 
	H.STAPER = 12
	H.STAINT = 10
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.facial_hair_color = H.hair_color
	if(H.gender == FEMALE)
		H.hairstyle =  "Messy (Rogue)"
	else
		H.hairstyle = "Messy"
		H.facial_hairstyle = "Beard (Manly)"
	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/wrestling, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 4, TRUE)
	if(prob(50))
		r_hand = /obj/item/rogueweapon/halberd/psyhalberd
		l_hand = /obj/item/rogueweapon/shield/tower/metal
	else
		r_hand = /obj/item/rogueweapon/spear/psyspear
		l_hand = /obj/item/rogueweapon/shield/tower/metal
