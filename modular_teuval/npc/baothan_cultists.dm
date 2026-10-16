/mob/living/carbon/human/species/human/northern/bcultist
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 30
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list()
	var/is_silent = FALSE /// Determines whether or not we will scream our funny lines at people.

/mob/living/carbon/human/species/human/northern/bcultist/retaliate(mob/living/L)
	var/newtarg = target
	.=..()
	if(target)
		aggressive=1
		wander = TRUE
		if(!is_silent && target != newtarg)
			say(pick(GLOB.highwayman_aggro))
			linepoint(target)

/mob/living/carbon/human/species/human/northern/bcultist/should_target(mob/living/L)
	if(L.stat != CONSCIOUS)
		return FALSE
	. = ..()

/mob/living/carbon/human/species/human/northern/bcultist/Initialize(mapload)
	. = ..()
	set_species(/datum/species/human/northern)
	gender = FEMALE
	var/obj/item/organ/breasts/breasts = getorganslot(ORGAN_SLOT_BREASTS)
	if(!breasts)
		breasts = new /obj/item/organ/breasts()
		breasts.Insert(src, TRUE, FALSE)
	if(breasts)
		breasts.breast_size = 10
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)
	is_silent = TRUE

/mob/living/carbon/human/species/human/northern/bcultist/after_creation()
	..()
	job = "Baothan Cultist"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	equipOutfit(new /datum/outfit/job/roguetown/human/species/human/northern/bcultist)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)

/mob/living/carbon/human/species/human/northern/bcultist/npc_idle()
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

/mob/living/carbon/human/species/human/northern/bcultist/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) /// do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/bcultist/pre_equip(mob/living/carbon/human/H)
	if(prob(40)) /// The Man With Dignity 
		shirt = /obj/item/clothing/suit/roguetown/shirt/tunic/purple
		pants = /obj/item/clothing/under/roguetown/tights/black
		shoes = /obj/item/clothing/shoes/roguetown/sandals
		neck = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha
		r_hand = /obj/item/rogueweapon/huntingknife/idagger
		belt = /obj/item/storage/belt/rogue/leather/cloth/sash
	else /// The Man Without
		pants = /obj/item/clothing/under/roguetown/loincloth
		if(prob(20))
			r_hand = /obj/item/rogueweapon/mace/woodclub
		else
			r_hand = /obj/item/rogueweapon/pick/decrepit
	H.STASTR = 9
	H.STASPD = 9
	H.STACON = 9
	H.STAWIL = 4
	H.STAPER = 4
	H.STAINT = 4 /// what Baothussy does to a mf. 
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.hairstyle =  "Messy (Rogue)"
	H.adjust_skillrank(/datum/skill/combat/swords, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 4, TRUE)
	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel

/// ////////////////////////////////////////////// /// 
/// /// "THE MAPPER'S BARELY DISGUIED FEITSH." /// /// 
/// ////////////////////////////////////////////// ///

/mob/living/carbon/human/species/demihuman // I ASSURE you, Maintainer, Half-naked Half-kin Baothan Cultist NPCs are a CRUCIAL part of the Baothan Cult Experience (TM) (All Rights Reserved)
	aggressive=1
	rude = TRUE
	mode = NPC_AI_IDLE
	faction = list("viking", "station")
	ambushable = FALSE
	dodgetime = 30
	flee_in_pain = TRUE
	d_intent = INTENT_PARRY
	possible_rmb_intents = list()
	var/is_silent = FALSE /// Determines whether or not we will scream our funny lines at people.

/mob/living/carbon/human/species/demihuman/bcultist/retaliate(mob/living/L)
	var/newtarg = target
	.=..()
	if(target)
		aggressive=1
		wander = TRUE
		if(!is_silent && target != newtarg)
			say(pick(GLOB.highwayman_aggro))
			linepoint(target)

/mob/living/carbon/human/species/demihuman/bcultist/should_target(mob/living/L)
	if(L.stat != CONSCIOUS)
		return FALSE
	. = ..()

/mob/living/carbon/human/species/demihuman/bcultist/Initialize(mapload)
	. = ..()
	set_species(/datum/species/demihuman)
	gender = FEMALE
	var/obj/item/organ/breasts/breasts = getorganslot(ORGAN_SLOT_BREASTS)
	if(!breasts)
		breasts = new /obj/item/organ/breasts()
		breasts.Insert(src, TRUE, FALSE)
	if(breasts)
		breasts.breast_size = 10 // GROK!? GIVE HER BIGGER TITS!!! NOW!!!
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)
	is_silent = TRUE

/mob/living/carbon/human/species/demihuman/bcultist/after_creation()
	..()
	job = "Baothan Cultist"
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	
	var/obj/item/organ/ears/fox_ears = getorgan(/obj/item/organ/ears)
	if(!fox_ears)
		fox_ears = new /obj/item/organ/ears/vulpkanin()
		fox_ears.Insert(src, TRUE, FALSE)
	if(fox_ears)
		fox_ears.accessory_type = /datum/sprite_accessory/ears/fox
		fox_ears.accessory_colors = "#fffaf5"

	var/obj/item/organ/tail/fox_tail = getorgan(/obj/item/organ/tail)
	if(!fox_tail)
		fox_tail = new /obj/item/organ/tail/vulpkanin()
		fox_tail.Insert(src, TRUE, FALSE)
	if(fox_tail)
		fox_tail.accessory_type = /datum/sprite_accessory/tail/fox2
		fox_tail.accessory_colors = "#fffaf5"

	hair_color = "#fffaf5"
	equipOutfit(new /datum/outfit/job/roguetown/human/species/demihuman/bcultist)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)
	if(organ_eyes)
		organ_eyes.eye_color = pick("27becc", "35cc27", "000000")
	update_hair()
	update_body()
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)

/mob/living/carbon/human/species/demihuman/bcultist/npc_idle()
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

/mob/living/carbon/human/species/human/northern/bcultist/handle_combat()
	if(mode == NPC_AI_HUNT)
		if(prob(2)) // do not make this big or else they NEVER SHUT UP
			emote("laugh")
	. = ..()

/datum/outfit/job/roguetown/human/species/human/northern/bcultist/pre_equip(mob/living/carbon/human/H)
	armor = /obj/item/clothing/suit/roguetown/armor/leather/bikini
	if(prob(20))
		armor = /obj/item/clothing/suit/roguetown/armor/leather/studded/bikini
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/bikini
	pants = /obj/item/clothing/under/roguetown/chainlegs/skirt
	if(prob(20))
		neck = /obj/item/clothing/neck/roguetown/gorget
	mask = /obj/item/clothing/mask/rogue/ragmask/black
	shoes = /obj/item/clothing/shoes/roguetown/boots
	belt = /obj/item/storage/belt/rogue/leather/rope/dark
	beltl = /obj/item/clothing/neck/roguetown/psicross/inhumen/baotha
	switch(rand(1, 100))
		if(1 to 55)
				beltr = null
		if(56 to 88)
				beltr = /obj/item/storage/belt/rogue/pouch/coins/poor
		if(88 to 100)
				beltr = /obj/item/storage/belt/rogue/pouch/coins/mid
	H.STASTR = 11
	H.STASPD = 11
	H.STACON = 10
	H.STAWIL = 10
	H.STAPER = 11
	H.STAINT = 10 
	H.eye_color = "27becc"
	H.hair_color = "61310f"
	H.hairstyle =  "Messy (Rogue)"
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE) 
	H.adjust_skillrank(/datum/skill/combat/whipsflails, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 4, TRUE)
	r_hand = /obj/item/rogueweapon/whip
	if(prob(30))
		r_hand = /obj/item/rogueweapon/flail
	if(prob(20))
		r_hand = /obj/item/rogueweapon/flail/sflail
	if(prob(90))
		l_hand = /obj/item/rogueweapon/shield/buckler
