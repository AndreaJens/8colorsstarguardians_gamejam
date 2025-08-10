class_name MessageList extends Resource

const redName = "Rhea"
const greenName = "V'iri"
const blueName = "Bree"
const yellowName = "Juni"
const magentaName = "Dua"
const barionName = "Barion"
const unknown = "???"

const redSprite = "RedCiv"
const redBlush = "RedBlush"
const greenSprite = "GreenCiv"
const blueSprite = "BlueCiv"
const yellowSprite = "YellowCiv"
const magentaSprite = "MagentaCiv"
const barionSprite = "barion"
const unknownSprite = "placeholder"
const noSprite = ""

const red = "#ff0000"
const green = "#00ff00"
const blue = "#0000ff"
const yellow = "#ffff00"
const cyan = "#00ffff"
const magenta = "#ff00ff"
const white = "#ffffff"
const black = "#000000"

var credits = [
	"[color=#ffff00][font_size=42]8-Colors Star Guardians[/font_size][/color]\n\nA game by Andrea \"Jens\" Demetrio",
	"[color=#ffff00][font_size=42]Programming, Design and Pixel Art[/font_size][/color]\n\nAndrea \"Jens\" Demetrio",
	"[color=#ffff00][font_size=42]Music[/font_size][/color]\n\nBLAST HARBOUR\nYeszo",
	"[color=#ffff00][font_size=42]Sound Effects[/font_size][/color]\n\nOsabisi (http://osabisi.sakura.ne.jp/m2/)\nhttps://soundeffect-lab.info/",
	#"[color=#ffff00][font_size=42]Testing[/font_size][/color]\n\nFeoden\nStavros\nMazzutakGames",
	"[color=#ffff00][font_size=42]Godot Consultants[/font_size][/color]\n\nPanthavma\nBLAST HARBOUR\nBenpaste",
	"[color=#ffff00][font_size=42]Special Thanks[/font_size][/color]\n\nLuca Demetrio\nEdoardo Milano\nThe GuruGuruTengu server\nThe GameLoop community",
	"[color=#ffff00][font_size=42]Made with Godot 4.0[/font_size][/color]\n\n(in 30 days, for the 8-colors game jam)",
	"[color=#ffff00][font_size=42]Thank you for playing![/font_size][/color]",
#	"",
#	"",
#	"",
#	"(yes, in the end, V'iri and Rhea got married)",
]

var messages : Dictionary = {
	# story intro
	"story_intro_1" : Message.new(
		redName, red, redSprite,
		"It's as you said, princess! They have\narrived!"	
	),
	"story_intro_2" : Message.new(
		yellowName, yellow, yellowSprite,
		"It doesn't look good! Eight monsters, each at a different corner of the city!"		
	),
	"story_intro_3" : Message.new(
		magentaName, magenta, magentaSprite,
		"We can do it! We have been preparing\nfor this for one year, by now!"	
	),
	"story_intro_4" :  Message.new(
		blueName, blue, blueSprite,
		"Unless we fail spectacularly, which\nis also a chance."
	),
	"story_intro_5" :  Message.new(
		greenName, green, greenSprite,
		"We can do it! We MUST do it!\nOtherwise, Earth is doomed!"		
	),
	"story_intro_6" : Message.new(
		redName, red, redSprite,
		"Okay, we follow the plan! Three of us\nattack the big monsters, while the\nother two keep the minions at bay!"
	),
	"story_intro_7" : Message.new(
		redName, red, redSprite,
		"The minions will keep on respawning\nuntil we defeat their master, so we\nneed someone to protect the citizens."
	),
	"story_intro_8" : Message.new(
		redName, red, redSprite,
		"The backup team will also help with\nthe main team's retreat, might the\nneed arise."	
	),
	"story_intro_9" : Message.new(
		redName, red, redSprite,
		"Everything clear? Then, let's rock!"	
	),
	"story_intro_10" : Message.new(
		redName, red, redSprite,
		"Star Guardians! TRANSFORM!"	
	),
	"story_intro_11" : Message.new(
		"INFO", white, "",
		"[color=#ffff00]Beating a boss will reward you with new skills[/color]"	
	),
	"story_intro_12" : Message.new(
		"INFO", white, "",
		"[color=#ffff00]Some bosses cannot be beaten without specific\nskills! Plan your actions accordingly[/color]"	
	),
	# kachukko
	"win_kachukko_1" : Message.new(
		redName, red, redSprite,
		"We did it! We broke eye-guy's shell!"	
	),
	"win_kachukko_2" : Message.new(
		redName, red, redSprite,
		"... but all my muscles are aching,\ndammit..."	
	),
	"win_kachukko_3" : Message.new(
		blueName, blue, blueSprite,
		"You're too old for this, " + redName + ". Simple\nas that."	
	),
	"win_kachukko_4" :  Message.new(
		redName, red, redSprite,
		"I'm... just 24, for the record."	
	),
	"win_kachukko_5" :  Message.new(
		blueName, blue, blueSprite,
		"Almost carbon-datable."	
	),
	"win_kachukko_6" : Message.new(
		redName, red, redSprite,
		"... remind me to rip off your tongue,\nonce this is all over, " + blueName + "."	
	),
	"win_kachukko_7" : Message.new(
		yellowName, yellow, yellowSprite,
		"Maybe you just need a full body\nmassage? I'll do one, free of charge,\nif you think it can help."	
	),
	"win_kachukko_8" : Message.new(
		redName, red, redSprite,
		"I might really... take up the offer,\nthanks."	
	),
	"win_kachukko_9" :  Message.new(
		greenName, green, greenSprite,
		"What is a \"full body massage\"?"	
	),
	"win_kachukko_10" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Laying a half-naked person on a bed\nand using my hands to stretch and fix\ntheir muscles."		
	),
	"win_kachukko_11" :  Message.new(
		greenName, green, greenSprite,
		"Could I... get one too?"	
	),
	"win_kachukko_12" : Message.new(
		yellowName, yellow, yellowSprite,
		"Sure. But be warned: it *will* hurt\nlike hell, even if you are an alien."	
	),
	"win_kachukko_13" :  Message.new(
		greenName, green, greenSprite,
		"If I do that together with " + redName + ", I\nshould be able to resist!"
	),
	"win_kachukko_14" :  Message.new(
		redName, red, redSprite,
		"*gasp*"	
	),
	"win_kachukko_15" : Message.new(
		yellowName, yellow, yellowSprite,
		"Two for the price of one? *crunch*\nChallenge accepted."	
	),
	# win against Buramba
	"win_buramba_1" : Message.new(
		yellowName, yellow, yellowSprite,
		"See? What did I tell you?\nThe shark got [color=#ffff00]FRIED[/color]!"		
	),
	"win_buramba_2" :  Message.new(
		yellowName, yellow, yellowSprite,
		"It was almost like when I went fishing with my mother!"		
	),
	"win_buramba_3" : Message.new(
		redName, red, redSprite,
		"Oh, did she use to bring you with her?"		
	),
	"win_buramba_4" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Yup! She taught me everything I know\nabout poaching and fishing with hand\ngrenades!"		
	),
	"win_buramba_5" : Message.new(
		redName, red, redSprite,
		"WHAT."		
	),
	"win_buramba_6" : Message.new(
		greenName, green, greenSprite,
		"P... poaching? F... fishing with hand\ngrenades? But those poor animals..."		
	),
	"win_buramba_7" : Message.new(
		redName, red, redSprite,
		"SHE WAS JOKING, PRINCESS!\nR... RIGHT, " + yellowName.to_upper() + "?!"	
	),
	"win_buramba_8" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Y... YES! I HAVE POSITIVELY NEVER\nTHROWN HAND GRENADES IN A LAKE TO\nSTUN SOME CARPS!"		
	),
	"win_buramba_9" :  Message.new(
		yellowName, yellow, yellowSprite,
		"AH! AH! AH!"		
	),
	"win_buramba_10" : Message.new(
		blueName, blue, blueSprite,
		"(Filthy cowards, at least have the\nBALLS to stand by your principles,\nas twisted as they are!)"	
	),
	"win_buramba_11" : Message.new(
		redName, red, redSprite,
		"(Not in front of our only hope to\nsave mankind!)"	
	),
	"win_buramba_12" : Message.new(
		blueName, blue, blueSprite,
		"(Do you want to bed her so badly,\n" + redName + "?)"	
	),
	"win_buramba_13" : Message.new(
		redName, red, redSprite,
		"*groan*"	
	),
	# zawaspu
	"win_zawaspu_1" : Message.new(
		blueName, blue, blueSprite,
		"Phew, one more down. As much as I\nlove fire, that was becoming too hot\nto handle."	
	),
	"win_zawaspu_2" : Message.new(
		greenName, green, greenSprite,
		"I feel sorry for them. They were\njust... doing their job."
	),
	"win_zawaspu_3" : Message.new(
		blueName, blue, blueSprite,
		"Didn't you say those things worked\nas trash incinerators, on your home\nplanet?"	
	),
	"win_zawaspu_4" :  Message.new(
		greenName, green, greenSprite,
		"Yes! They did! There were so many of\nthem! Burning trash with colorful\nplasma beams!"	
	),
	"win_zawaspu_5" :  Message.new(
		blueName, blue, blueSprite,
		"And you said they were \"just doing\ntheir job\", right now?"	
	),
	"win_zawaspu_6" : Message.new(
		greenName, green, greenSprite,
		"Absolutely yes!"	
	),
	"win_zawaspu_7" : Message.new(
		blueName, blue, blueSprite,
		"... do you realize you just called us\n-and humans at large- \"trash\",\nprincess?"	
	),
	"win_zawaspu_8" : Message.new(
		greenName, green, greenSprite,
		"Oh, I'm perfectly aware of it!\nHumans were genetic rubbish that was\ndiscarded while making our planet!"	
	),
	"win_zawaspu_9" :  Message.new(
		yellowName, yellow, yellowSprite,
		"H... huh. That doesn't sound like a\ncompliment."	
	),
	"win_zawaspu_10" :  Message.new(
		greenName, green, greenSprite,
		"But... but! There's value in trash!\nNot all that's thrown away is useless!"		
	),
	"win_zawaspu_11" :  Message.new(
		blueName, blue, blueSprite,
		"That wasp tried to burn you too. Does\nthat make you \"trash\" too, princess?"	
	),
	"win_zawaspu_12" : Message.new(
		greenName, green, greenSprite,
		"T... that's mean! I... I'm not trash!\nI mean we! I mean... UGH!"	
	),
	"win_zawaspu_13" :  Message.new(
		blueName, blue, blueSprite,
		"Aaaaand here we go again with space\nracism."		
	),
	# nosferazzu
	"win_nosferazzu_1" : Message.new(
		magentaName, magenta, magentaSprite,
		"Farewell, spirit! May you find your\nway to the afterlife."	
	),
	"win_nosferazzu_2" : Message.new(
		greenName, green, greenSprite,
		"They looked so sad, while fading\naway..."		
	),
	"win_nosferazzu_3" : Message.new(
		greenName, green, greenSprite,
		"Maybe... they just wanted to play?"	
	),
	"win_nosferazzu_4" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Unfortunately, this isn't a suitable\nrealm for the dead. Like it or not,\nthey don't belong to this world."	
	),
	"win_nosferazzu_5" :  Message.new(
		greenName, green, greenSprite,
		"Do I... belong to this world, " + magentaName + "?"	
	),
	"win_nosferazzu_6" : Message.new(
		magentaName, magenta, magentaSprite,
		"Not... really? But you are fighting\nfor it. That has to count for\nsomething."	
	),
	"win_nosferazzu_7" : Message.new(
		yellowName, yellow, yellowSprite,
		"Oi! The princess belongs to this\nheckin' planet as much as we do!\nWe're like family, at this point!"
	),
	"win_nosferazzu_8" : Message.new(
		blueName, blue, blueSprite,
		"(The most dysfuctional family ever\nseen, if so.)"
	),
	"win_nosferazzu_9" :  Message.new(
		greenName, green, greenSprite,
		"If we are family, who's the mom?"
	),
	"win_nosferazzu_10" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Duh, obviously " + redName + "."		
	),
	"win_nosferazzu_11" :  Message.new(
		redName, red, redSprite,
		"ME? Why me, specifically?"		
	),
	"win_nosferazzu_12" : Message.new(
		yellowName, yellow, yellowSprite,
		"You are the oldest, wisest, sanest\namong us and radiate \"Team Mom\" energy from every pore."
	),
	"win_nosferazzu_13" :  Message.new(
		redName, red, redSprite,
		"... when you put it like this..."		
	),
	# pflanz
	"win_pflanz_1" : Message.new(
		blueName, blue, blueSprite,
		"YES! BURN! BUUUUURN!"	
	),
	"win_pflanz_2" : Message.new(
		greenName, green, greenSprite,
		"That flower that blossomed from its\ncorpse... is so beautiful."		
	),
	"win_pflanz_3" : Message.new(
		blueName, blue, blueSprite,
		"From fire and ashes, new, wonderful\nlife blooms. It's the cycle of death\nand rebirth."	
	),
	"win_pflanz_4" :  Message.new(
		greenName, green, greenSprite,
		"Have you seen its color? It's such a\nmajestic shade of red! So lovely, so\ndelicate... just like " + redName + "'s hair!"
	),
	"win_pflanz_5" :  Message.new(
		redName, red, redSprite,
		"*gasp*"		
	),
	"win_pflanz_6" : Message.new(
		yellowName, yellow, yellowSprite,
		"And " + redName + "'s cheeks."
	),
	"win_pflanz_7" : Message.new(
		magentaName, magenta, magentaSprite,
		"And now, even " + redName + "'s face."
	),
	"win_pflanz_8" : Message.new(
		blueName, blue, blueSprite,
		"As red as a traffic light."
	),
	"win_pflanz_9" :  Message.new(
		greenName, green, greenSprite,
		"Oh, wow! You're right!\nThat's so, so cute!"
	),
	"win_pflanz_10" :  Message.new(
		redName, red, redSprite,
		"GALS! STOP RIGHT THERE!"		
	),
	"win_pflanz_11" :  Message.new(
		redName, red, redSprite,
		"I have twisted necks for way less!"		
	),
	"win_pflanz_12" : Message.new(
		yellowName, yellow, yellowSprite,
		"Aaaaaw, come on! We were just teasin'\na little!"
	),
	"win_pflanz_13" :  Message.new(
		redName, red, redSprite,
		"No time for jokes! L... let's get\nready for the next battle!"		
	),
	# becue
	"win_becue_1" : Message.new(
		blueName, blue, blueSprite,
		"Rest in ashes, o fiery flamebringer...\nI'll miss your fire."	
	),
	"win_becue_2" : Message.new(
		greenName, green, greenSprite,
		"I'm sorry you feel like that, but we\nhad to do it."		
	),
	"win_becue_3" : Message.new(
		blueName, blue, blueSprite,
		"I want a miniature one of those, when\nthis is over. You promised you'll find\none for me, right?"	
	),
	"win_becue_4" :  Message.new(
		greenName, green, greenSprite,
		"I did. Not going back on my word!"
	),
	"win_becue_5" :  Message.new(
		redName, red, redSprite,
		"Wait, " + blueName + ", were you serious? Really?"		
	),
	"win_becue_6" : Message.new(
		blueName, blue, blueSprite,
		"Dead serious!"
	),
	"win_becue_7" : Message.new(
		magentaName, magenta, magentaSprite,
		"Would you really live together with a\nwalking, mechanical fire hazard?"
	),
	"win_becue_8" : Message.new(
		blueName, blue, blueSprite,
		"Huh-uh! Can't be more dangerous than\na robot vacuum!"
	),
	"win_becue_9" :  Message.new(
		magentaName, magenta, magentaSprite,
		"And they say *I* am the weird one."
	),
	"win_becue_10" :  Message.new(
		yellowName, yellow, yellowSprite,
		"(Well, you *are* weird, but I'm not\nin a position to judge you.)"		
	),
	"win_becue_11" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Yeah, you aren't."	
	),
	"win_becue_12" : Message.new(
		yellowName, yellow, yellowSprite,
		"H... how did you hear me? I didn't\neven open my mouth!"
	),
	"win_becue_13" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Words are but a speck of dust in the\ngrand scheme of the reality matrix."		
	),
	"win_becue_14" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Every gesture, every movement, is\nleaking information. Think about it,\nwhen you are around me."		
	),
	"win_becue_15" : Message.new(
		yellowName, yellow, yellowSprite,
		"That was... creepy..."
	),
	# dragato
	"win_dragato_1" : Message.new(
		yellowName, yellow, yellowSprite,
		"DRAGON'S DOWN! HEEEEECK YEAH!\nTHAT was what I call a team win!"		
	),
	"win_dragato_2" : Message.new(
		magentaName, magenta, magentaSprite,
		"My tarots didn't predict such a tight-\nknit cooperation! We have improved so much!"			
	),
	"win_dragato_3" : Message.new(
		greenName, green, greenSprite,
		"D... Dragato is down! I can't believe it! I... I think this time we can\nwin, if we keep on going on like this!"		
	),
	"win_dragato_4" : Message.new(
		greenName, green, greenSprite,
		"YES! This time, it won't end like on\nTalmat or Jemeza!"
	),
	"win_dragato_5" :  Message.new(
		redName, red, redSprite,
		"Talmat? Jemeza?"		
	),
	"win_dragato_6" : Message.new(
		greenName, green, greenSprite,
		"... the last two planets where I...\nunsuccessfully mounted a defense\nagainst those monsters."			
	),
	"win_dragato_6b" : Message.new(
		greenName, green, greenSprite,
		"Oh, the last two planets where I\norganized a last line of defense\nagainst those monsters!"			
	),
	"win_dragato_7" :  Message.new(
		blueName, blue, blueSprite,
		"Wait. There were [color=#ffff00]other planets\nattacked[/color] before Earth?!"	
	),
	"win_dragato_7b" :  Message.new(
		blueName, blue, blueSprite,
		"Wait. They [color=#ffff00]attacked other planets[/color],\nbefore Earth?!"	
	),
	"win_dragato_8" :  Message.new(
		greenName, green, greenSprite,
		"Yup! Six of them, in the past six\nterrestrial years!"		
	),
	"win_dragato_9" : Message.new(
		blueName, blue, blueSprite,
		"And... how many of them repelled the\ninvasion?"			
	),
	"win_dragato_10" : Message.new(
		greenName, green, greenSprite,
		"..."		
	),
	"win_dragato_10b" : Message.new(
		greenName, green, greenSprite,
		"Huuuuuh... none?"		
	),
	"win_dragato_11" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Uh-oh. That sounds..."			
	),
	"win_dragato_12" : Message.new(
		blueName, blue, blueSprite,
		"... awfully bad."	
	),
	"win_dragato_13" : Message.new(
		greenName, green, greenSprite,
		"I've barely managed to escape, before\neverything else was scorched."	
	),
	"win_dragato_13a" : Message.new(
		greenName, green, greenSprite,
		"A... at least, I managed to get away\ninside my escape pod!"	
	),
	"win_dragato_13b" : Message.new(
		greenName, green, greenSprite,
		"... and every single person I knew\nthere died horribly."	
	),
	"win_dragato_13d" : Message.new(
		greenName, green, greenSprite,
		"B... but... huh, yes. Not much left,\nafter their attack."	
	),
	"win_dragato_14" : Message.new(
		redName, red, redSprite,
		"Why... didn't you tell us before?"			
	),
	"win_dragato_14b" : Message.new(
		redName, red, redSprite,
		greenName + "! Why didn't you tell us before?!"			
	),
	"win_dragato_15" :  Message.new(
		greenName, green, greenSprite,
		"If I told you you were gonna face a\ngroup of alien monsters that razed\nsix planets..."			
	),
	"win_dragato_15b" :  Message.new(
		greenName, green, greenSprite,
		"... would you still have accepted to\nfight them?"			
	),
	"win_dragato_16" :  Message.new(
		blueName, blue, blueSprite,
		"Nope. I would have stolen your escape\npod instead."	
	),
	"win_dragato_17" :  Message.new(
		yellowName, yellow, yellowSprite,
		"And left everybody else to die?"			
	),
	"win_dragato_18" :  Message.new(
		blueName, blue, blueSprite,
		"Hey, look at the positive side: More\nwork for our little, pink-haired,\ncertified medium."	
	),
	"win_dragato_18b" :  Message.new(
		blueName, blue, blueSprite,
		"Hey, look at the positive side: More\nwork all the surviving mediums!"	
	),
	"win_dragato_19" :  Message.new(
		yellowName, yellow, yellowSprite,
		"You know what? Fair."			
	),
	"win_dragato_20" : Message.new(
		magentaName, magenta, magentaSprite,
		"... it seems my tarots were right.\nWe still are the same bunch of idiots."			
	),
	# crawbo
	"win_crawbo_1" : Message.new(
		yellowName, yellow, yellowSprite,
		"DOWN FOR THE COUNT! SUCK IT,\nTRASHTACEAN!"	
	),
	"win_crawbo_2" : Message.new(
		greenName, green, greenSprite,
		"(... this enemy required almost all\nof our energies to defeat.)"		
	),
	"win_crawbo_3" : Message.new(
		greenName, green, greenSprite,
		"(I MUST use more of my power, from\nnow on. I can't allow this to end\nbadly because of my inaction!)"	
	),
	"win_crawbo_4" :  Message.new(
		redName, red, redSprite,
		"Princess? Anything the matter? You\nseem lost."
	),
	"win_crawbo_5" :  Message.new(
		greenName, green, greenSprite,
		"It's... fine, really. I'm just...\na little bit tired."		
	),
	"win_crawbo_6" : Message.new(
		redName, red, redSprite,
		"When everything is over, I'll take\nyou to a lake nearby to relax... and\nI'll finally teach you how to swim!"
	),
	"win_crawbo_7" : Message.new(
		greenName, green, greenSprite,
		"Oh! That... would be wonderful! I've\nalways wanted to learn, but never had\na chance!"		
	),
	"win_crawbo_8" : Message.new(
		blueName, blue, blueSprite,
		"... and you almost drowned last time\nyou tried."
	),
	"win_crawbo_9" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Almost. My tarots predicted her woes, fortunately, so we could act quickly!"
	),
	"win_crawbo_10" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Your tarots my a$$! It was I and " + redName + "\nwho jumped into the water to save her!"
	),
	"win_crawbo_11" :  Message.new(
		yellowName, yellow, yellowSprite,
		"We arrived in time just by sheer luck!"
	),
	"win_crawbo_12" :  Message.new(
		redName, red, redSprite,
		"... fortunately, she was perfectly\nfine. But if it took us just a bit\nlonger..."
	),
	"win_crawbo_13" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Worst case scenario, it would have\nbeen up to my mother to do something\nabout it."		
	),
	"win_crawbo_14" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Is she a paramedic? A surgeon? A\nhealer?"		
	),
	"win_crawbo_15" : Message.new(
		yellowName, yellow, yellowSprite,
		"Nah, she works at the morgue. She's\nvery good at dissecting corpses!"
	),
	"win_crawbo_16" :  Message.new(
		magentaName, magenta, magentaSprite,
		"She's a CORONER?!"		
	),
	"win_crawbo_17" : Message.new(
		yellowName, yellow, yellowSprite,
		"Oh, she doubles as undertaker too,\nwhen she's off-duty! If you need to\nbury a grandpa, lemme know!"
	),
	"win_crawbo_18" : Message.new(
		yellowName, yellow, yellowSprite,
		"I'm sure I can convince her to give\nyou a hefty discount!"
	),
	"win_crawbo_19" :  Message.new(
		magentaName, magenta, magentaSprite,
		"..."		
	),
	"win_crawbo_20" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Tell me, has she ever met a ghost? An\napparition? A restless soul? I MUST\nKNOW!"		
	),
	"win_crawbo_21" : Message.new(
		yellowName, yellow, yellowSprite,
		"I... huh, am not privy to the details,\nBUT! I can... huh, put you in touch\nwith her."
	),
	"win_crawbo_22" : Message.new(
		blueName, blue, blueSprite,
		"(I'm sure those two weirdos will get\nalong very well.)"
	),
	# kachukko
	"defeat_kachukko_1" : Message.new(
		yellowName, yellow, yellowSprite,
		"Eye-guy is sturdier than we thought.\nThat eye laser is tremendous."		
	),
	"defeat_kachukko_2" :  Message.new(
		magentaName, magenta, magentaSprite,
		"We need a way [color=#ffff00]to breach its defenses[/color]!"		
	),
	"defeat_kachukko_3" :  Message.new(
		blueName, blue, blueSprite,
		"... or maybe a way [color=#ffff00]to increase OUR\ndurability[/color]!"		
	),
	"defeat_kachukko_4" : Message.new(
		redName, red, redSprite,
		"We can't give up like this. My fist...\nhow can I strengthen it?"		
	),
	"defeat_kachukko_4b" : Message.new(
		redName, red, redSprite,
		"My fist... [color=#ffff00]might be strong enough now[/color]. I'll breach that white shell!"		
	),
	# buramba
	"defeat_buramba_1" : Message.new(
		redName, red, redSprite,
		"... that frickin' fish kicked our\nasses to the Thames and back..."		
	),
	"defeat_buramba_2" :  Message.new(
		yellowName, yellow, yellowSprite,
		"I just gotta fry it [color=#ffff00]FASTER[/color]!\nNext time, it will be [color=#ffff00]SHOCKING[/color]!"		
	),
	"defeat_buramba_3" : Message.new(
		redName, red, redSprite,
		"I somehow envy your optimism, " + yellowName + "..."		
	),
	# zawaspu
	"defeat_zawaspu_1" : Message.new(
		redName, red, redSprite,
		"A napalm-spewing wasp?! Seriously?"		
	),
	"defeat_zawaspu_2" :  Message.new(
		greenName, green, greenSprite,
		"On my home planet, we employed them\nin incinerators! It was a sight to\nbehold!"		
	),
	"defeat_zawaspu_3" : Message.new(
		redName, red, redSprite,
		"With all due respect, princess..." 	
	),
	"defeat_zawaspu_3b" : Message.new(
		redName, red, redSprite,
		"... fangirling over the insect that\nalmost killed us isn't going to win\nyou our sympathy, princess."		
	),
	"defeat_zawaspu_3c" :  Message.new(
		greenName, green, greenSprite,
		"B... but they were so cool! I loved\nwatching them in action!"		
	),
	"defeat_zawaspu_4" : Message.new(
		magentaName, magenta, magentaSprite,
		"If only we had a way [color=#ffff00]to shield\nourselves from fire[/color]..."	
	),
	"defeat_zawaspu_4b" : Message.new(
		blueName, blue, blueSprite,
		"Fire is good and perfect, so I won't\naccept this slander. Yet... [color=#ffff00]I might\nhave what it takes to deal with it[/color]."	
	),
	# nosferazzu
	"defeat_nosferazzu_1" : Message.new(
		redName, red, redSprite,
		"A... ghost? That thing is a ghost?\nOur attacks don't work on sprits!"		
	),
	"defeat_nosferazzu_2" :  Message.new(
		greenName, green, greenSprite,
		"Mine and " + magentaName + "'s seemed to have some\neffect, though..."		
	),
	"defeat_nosferazzu_3" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Yes, but it wasn't enough! One of us\nneeds to [color=#ffff00]purge that ectoplasm[/color]!"		
	),
	"defeat_nosferazzu_4" : Message.new(
		magentaName, magenta, magentaSprite,
		"To think I'd meet a real ghost!\nThat's so exciting!"		
	),
	"defeat_nosferazzu_5" : Message.new(
		redName, red, redSprite,
		"Didn't know you were into seances."		
	),
	"defeat_nosferazzu_6" : Message.new(
		magentaName, magenta, magentaSprite,
		"I'm a certified medium! Wanna talk\nwith your beloved dead uncle? I can\nhelp you with it!"		
	),
	"defeat_nosferazzu_7" : Message.new(
		redName, red, redSprite,
		"I... how did you know that?!"		
	),
	"defeat_nosferazzu_8" : Message.new(
		magentaName, magenta, magentaSprite,
		"We'll have time to talk about it\nlater, boss!"		
	),
	# pflanz
	"defeat_pflanz_1" : Message.new(
		greenName, green, greenSprite,
		"*Sigh* plants on my home planet were\nwaaaaay nicer. I kind of miss them."		
	),
	"defeat_pflanz_2" : Message.new(
		redName, red, redSprite,
		"Do you like flowers, princess?"		
	),
	"defeat_pflanz_3" : Message.new(
		greenName, green, greenSprite,
		"Oh, I love them! But this one..."		
	),
	"defeat_pflanz_4" :  Message.new(
		blueName, blue, blueSprite,
		"This one needs to be uprooted and\n[color=#ffff00]BURNED WITH EXTREME PREJUDICE[/color]!"		
	),
	"defeat_pflanz_5" :  Message.new(
		blueName, blue, blueSprite,
		"I'll take care of it! My blood is\nboiling!"		
	),
	"defeat_pflanz_6" : Message.new(
		redName, red, redSprite,
		"(Good grief, she's a bona fide\npyromaniac...)"
	),
	# becue
	"defeat_becue_1" : Message.new(
		blueName, blue, blueSprite,
		"*squeeing* THOSE FLAMES! SO NICE! SO\nFIERY! That cutie is my spirit animal!"		
	),
	"defeat_becue_2" : Message.new(
		blueName, blue, blueSprite,
		"I want one of them for myself! Can\nI, princess? Pretty please!"			
	),
	"defeat_becue_3" : Message.new(
		greenName, green, greenSprite,
		"H... huh, yes? When everything is\nsettled, I'll... arrange for you to\nget one."		
	),
	"defeat_becue_3b" : Message.new(
		blueName, blue, blueSprite,
		"THANKSABUNCHSOMUCH!"		
	),
	"defeat_becue_4" :  Message.new(
		yellowName, yellow, yellowSprite,
		"You absolute pyromaniac tool! You\nshould [color=#ffff00]shield us from fire[/color], not cheer\nfor that walkin' ashtray!"		
	),
	"defeat_becue_4b" : Message.new(
		blueName, blue, blueSprite,
		"And pray, how?! Do you think I can\n[color=#ffff00]create bubbles out of nothing[/color]?"			
	),
	"defeat_becue_5" :  Message.new(
		redName, red, redSprite,
		"That might even not be enough! That\nthing healed itself using its own\nflames!"		
	),
	"defeat_becue_6" : Message.new(
		magentaName, magenta, magentaSprite,
		"I wonder if there's a way to [color=#ffff00]use that\nto our advantage[/color]..."	
	),
	# dragato
	"defeat_dragato_1" : Message.new(
		blueName, blue, blueSprite,
		"Two heads?! THAT'S NOT FAIR!"		
	),
	"defeat_dragato_2" : Message.new(
		yellowName, yellow, yellowSprite,
		"YEAH, THAT'S PLAIN CHEATING!"			
	),
	"defeat_dragato_3" : Message.new(
		redName, red, redSprite,
		"Calm down, you two! Take a deep\nbreath. They have to have a weakness!"		
	),
	"defeat_dragato_4" : Message.new(
		magentaName, magenta, magentaSprite,
		"The [color=#ffff00]electric head[/color] seemed to be the\none supporting the other. The [color=#ffff00]ice\nhead[/color] was very selfish, in contrast."		
	),
	"defeat_dragato_5" :  Message.new(
		redName, red, redSprite,
		"Yes, precisely. They acted almost like\nan old married couple."		
	),
	"defeat_dragato_6" : Message.new(
		blueName, blue, blueSprite,
		"I wonder if the princess and you will end up like that."			
	),
	"defeat_dragato_7" :  Message.new(
		greenName, green, greenSprite,
		redName + " and I... married?"		
	),
	"defeat_dragato_8" :  Message.new(
		redName, red, redSprite,
		"H... huh."		
	),
	"defeat_dragato_9" : Message.new(
		blueName, blue, blueSprite,
		"Oh, silly me, I wasn't supposed to\nsay that out loud."			
	),
	"defeat_dragato_10" : Message.new(
		yellowName, yellow, yellowSprite,
		"(You scoundrel, that was marvelously, exceptionally brutal. WELL DONE!)"			
	),
	"defeat_dragato_11" :  Message.new(
		blueName, blue, blueSprite,
		"(Thanks. I'm SO tired of our big boss\nmelting like butter every time Little\nMiss Starlight says something.)"			
	),
	"defeat_dragato_12" : Message.new(
		magentaName, magenta, magentaSprite,
		"Anyway, when we decide to take on the dragon again, I want to be in the main\nattack force."	
	),
	"defeat_dragato_13" : Message.new(
		magentaName, magenta, magentaSprite,
		"I'm the only one who can [color=#ffff00]hit both\nheads at the same time[/color] with my Aurora\nNeon."	
	),
	"defeat_dragato_14" : Message.new(
		yellowName, yellow, yellowSprite,
		"You'll have to talk louder: " + redName + " is\nstill experiencing a blue screen of\ndeath."			
	),
	"defeat_dragato_15" :  Message.new(
		blueName, blue, blueSprite,
		"A GREEN screen of death, you mean."			
	),
	"defeat_dragato_16" :  Message.new(
		greenName, green, greenSprite,
		"(I... why is my heart racing? Staying\non this planet is having some unpredictable effects on my mind...)"	
	),
	# crawbo
	"defeat_crawbo_1" : Message.new(
		redName, red, redSprite,
		"... that crustacean is a hard nut to\ncrack."		
	),
	"defeat_crawbo_2" : Message.new(
		yellowName, yellow, yellowSprite,
		"Its shell is hard as heck. I've almost\ninjured myself by hitting it!"			
	),
	"defeat_crawbo_3" : Message.new(
		yellowName, yellow, yellowSprite,
		"... but I think it became softer [color=#ffff00]when\nit used that weird power up[/color]."		
	),
	"defeat_crawbo_4" : Message.new(
		magentaName, magenta, magentaSprite,
		"Yeah, I felt it. Seems like it\nsacrificed its defense and speed to\nboost its offense."		
	),
	"defeat_crawbo_5" :  Message.new(
		redName, red, redSprite,
		"Maybe we should [color=#ffff00]spare our energies\nand focus our best attacks for when\nthat happens[/color]."		
	),
	"defeat_crawbo_6" : Message.new(
		yellowName, yellow, yellowSprite,
		"If we could [color=#ffff00]slow it down[/color] too, maybe..."					
	),
	"defeat_crawbo_7" :  Message.new(
		blueName, blue, blueSprite,
		"OKAY! Less talk, more action! Time to\nsend that thing back to the chesspit\nit belongs to!"
	),
	
	# barion
	"intro_barion_1" : Message.new(
		yellowName, yellow, yellowSprite,
		"That was the last one!"		
	),
	"intro_barion_2" : Message.new(
		redName, red, redSprite,
		"Eight out of eight! WE DID IT!"			
	),
	"intro_barion_3" : Message.new(
		magentaName, magenta, magentaSprite,
		"Not even my tarots could predict this\noutcome! It's incredible!"		
	),
	"intro_barion_4" : Message.new(
		blueName, blue, blueSprite,
		"Okay, princess. Our job here is done.\nGoodbye and thanks for all the fish."		
	),
	"intro_barion_5" : Message.new(
		blueName, blue, blueSprite,
		"Safe travel back to your home planet.\nI hope we won't meet again."		
	),
	"intro_barion_6" :  Message.new(
		greenName, green, greenSprite,
		"... it's not over. He hasn't shown\nup yet."		
	),
	"intro_barion_7" :  Message.new(
		redName, red, redSprite,
		"He? Who's he?"	
	),
	"intro_barion_8" :  Message.new(
		unknown, white, unknownSprite,
		"Darling, you hurt my feelings. You\nhaven't told your pets about me? How\nshameful of you!"		
	),
	"intro_barion_9" : Message.new(
		barionName, white, barionSprite,
		"But allow me to introduce myself.\nI am prince Barion of Entelechia."			
	),
	"intro_barion_10" : Message.new(
		blueName, blue, blueSprite,
		"(Great. Yet another noble space\nsupremacist. Is there a 3x2 discount\non them?)"			
	),
	"intro_barion_11" :  Message.new(
		yellowName, yellow, yellowSprite,
		"(Those aliens need a French\nRevolution as soon as reasonably\npossible.)"			
	),
	"intro_barion_12" : Message.new(
		barionName, white, barionSprite,
		"You have fought better than the last\nsix times, but this is the end of\nthe line."		
	),
	"intro_barion_13" : Message.new(
		barionName, white, barionSprite,
		"You won't escape me ever again and\nwill finally become my WIFE!"	
	),
	"intro_barion_14" : Message.new(
		redName, red, redSprite,
		"Your... WHAT?"			
	),
	"intro_barion_15" :  Message.new(
		greenName, green, greenSprite,
		"... you... You've destroyed six\ncivilisations to capture me and you\nstill don't get it?"		
	),
	"intro_barion_15b" :  Message.new(
		greenName, green, greenSprite,
		"I! WILL! NEVER! BE! YOURS!"		
	),
	"intro_barion_16" :  Message.new(
		redName, red, redSprite,
		"Are you telling me that... he\ndestroyed SIX ENTIRE PLANETS just\nbecause...?"			
	),
	"intro_barion_17" :  Message.new(
		barionName, white, barionSprite,
		"Because she kept on running away from\nme, yes. She... and her infinite power\npotential!"	
	),
	"intro_barion_18" :  Message.new(
		barionName, white, barionSprite,
		greenName + " is the ultimate product of our\nEntelechian engineering and breeding\nprogram!"	
	),
	"intro_barion_19" :  Message.new(
		barionName, white, barionSprite,
		"She can produce, manipulate and\ndistribute so much energy that, in\nthe right hands..."
	),
	"intro_barion_19b" :  Message.new(
		barionName, white, barionSprite,
		"... she could make any army\nUNSTOPPABLE!"
	),
	"intro_barion_20" :  Message.new(
		barionName, white, barionSprite,
		"Now, if you want me to spare your\nlittle pets THIS TIME, what about\ngiving up... and becoming my wife?"
	),
	"intro_barion_21" : Message.new(
		redName, red, redSprite,
		"Your wife? Cut the bullcrap."			
	),
	"intro_barion_23" : Message.new(
		redName, red, redSprite,
		greenName + " is going to be MY WIFE!"			
	),
	"intro_barion_24" :  Message.new(
		greenName, green, greenSprite,
		redName.to_upper() + "!!!"	
	),
	"intro_barion_25" :  Message.new(
		yellowName, yellow, yellowSprite,
		"FRICKIN'! FINALLY!"			
	),
	"intro_barion_26" : Message.new(
		blueName, blue, blueSprite,
		"To the surprise of literally nobody."			
	),
	"intro_barion_27" : Message.new(
		magentaName, magenta, magentaSprite,
		"WELL SAID, BOSS!"			
	),
	"intro_barion_28" : Message.new(
		redName, red, redSprite,
		"And if she says no? THEN IT'S FINE\nANYWAY! Life isn't a single player\ngame! Her choices matter!"
	),
	"intro_barion_29" : Message.new(
		redName, red, redSprite,
		"And you... you'll have to march on\nour corpses, if you want to take away\nher freedom!"
	),
	"intro_barion_30" :  Message.new(
		barionName, white, barionSprite,
		"I was going to do that anyway, so\nthis isn't changing my plans in the\nslightest."
	),
	"intro_barion_31" : Message.new(
		redName, red, redSprite,
		"GALS! Are we ready? For " + greenName + "'s\nfreedom!"
	),
	"intro_barion_32" : Message.new(
		magentaName, magenta, magentaSprite,
		"For our planet!"
	),
	"intro_barion_33" : Message.new(
		yellowName, yellow, yellowSprite,
		"For ourselves!"
	),
	"intro_barion_34" : Message.new(
		blueName, blue, blueSprite,
		"For my tax returns!"
	),
	"intro_barion_35" : Message.new(
		redName, red, redSprite,
		"STAR GUARDIANS! TRANSFORM!"
	),
	"defeat_barion_1" : Message.new(
		greenName, green, greenSprite,
		"He's... he's still too strong!"		
	),
	"defeat_barion_2" : Message.new(
		redName, red, redSprite,
		greenName + "! Don't think about us! Take\nyour escape pod and RUN!"			
	),
	"defeat_barion_3" : Message.new(
		redName, red, redSprite,
		"You have come too far to give up!\nNext time will be the right one!"		
	),
	"defeat_barion_4" : Message.new(
		greenName, green, greenSprite,
		redName + "... I... I CAN'T LEAVE YOU BEHIND!"		
	),
	"defeat_barion_5" : Message.new(
		greenName, green, greenSprite,
		"I won't leave any of you behind!\nI'm done running away!"		
	),
	"defeat_barion_6" :  Message.new(
		greenName, green, greenSprite,
		"My power... my power is flowing!\nAnd it is all for you!"		
	),
	"defeat_barion_7" :  Message.new(
		greenName, green, greenSprite,
		"Please! Accept my energy... and FIGHT\nWITH ME!"	
	),
	"defeat_barion_8" :  Message.new(
		"INFO", white, "",
		"[color=#ffff00]All party stats increased by 20%![/color]"		
	),
	"defeat_barion_9" :  Message.new(
		redName, red, redSprite,
		"It's still not enough!"		
	),
	"defeat_barion_10" :  Message.new(
		greenName, green, greenSprite,
		"THEN I'LL MAKE IT ENOUGH!"	
	),
	"defeat_barion_11" :  Message.new(
		greenName, green, greenSprite,
		"Here! Take more of my energy!\nIt's all for you!"	
	),
	"win_barion_1" : Message.new(
		barionName, white, barionSprite,
		"GAAAAAH! I... impossible!"		
	),
	"win_barion_2" : Message.new(
		barionName, white, barionSprite,
		"It's all... ALL YOUR FAULT, " + greenName + "!\nYou lent your precious energy to\nthese PESTS! *cough*"	
	),
	"win_barion_3" : Message.new(
		redName, red, redSprite,
		"These pests have names! And lives!\nAnd emotions!"		
	),
	"win_barion_4" : Message.new(
		barionName, white, barionSprite,
		"... all genetic rubbish... discarded\nwhile advancing Entelechian science..."	
	),
	"win_barion_5" : Message.new(
		barionName, white, barionSprite,
		"N... now, tell them the truth, will\nyou? Tell them where your power comes\nfrom!"	
	),
	"win_barion_5b" : Message.new(
		barionName, white, barionSprite,
		"Energy cannot be created, nor\ndestroyed, only... transferred!"	
	),
	"win_barion_6" :  Message.new(
		greenName, green, greenSprite,
		"..."		
	),
	"win_barion_7" :  Message.new(
		barionName, white, barionSprite,
		greenName + " absorbs life force from her\nsurroundings... and diverts it\nhowever it pleases her. "	
	),
	"win_barion_8" :  Message.new(
		barionName, white, barionSprite,
		"This is how the first planet fell: Not\nby my hand, but because she SUCKED IT\nDRY! SHE KILLED EVERYONE!"		
	),
	"win_barion_9" :  Message.new(
		greenName, green, greenSprite,
		"... I did it unconsciously, because\nyou tried to kidnap me. I've learned\nto control my power..."			
	),
	"win_barion_10" :  Message.new(
		greenName, green, greenSprite,
		"... and I vowed never to use it\nagain. But you kept coming, and\ncoming. And coming."	
	),
	"win_barion_11" :  Message.new(
		greenName, green, greenSprite,
		"I'm not the same scared kid from six\nyears ago, Barion. And now, I won't\nneed to use my \"gift\" ever again."	
	),
	"win_barion_12" :  Message.new(
		barionName, white, barionSprite,
		"(GGGGGH! I can't even... lift one\nfinger. THIS PAIN, DAMMIT!)"		
	),
	"win_barion_13" : Message.new(
		blueName, blue, blueSprite,
		"Well, this means Mission Accomplished:\nAll Your Base Are Belong to Us."		
	),
	"win_barion_14" : Message.new(
		yellowName, yellow, yellowSprite,
		"So, what do we do with him?"	
	),
	"win_barion_15" : Message.new(
		blueName, blue, blueSprite,
		"We force him to dig his own grave and\nkill him right after?"		
	),
	"win_barion_16" :  Message.new(
		magentaName, magenta, magentaSprite,
		"HEY! That's BRUTAL! We aren't\nassassins!"		
	),
	"win_barion_17" :  Message.new(
		blueName, blue, blueSprite,
		"But this guy is. Six planets. We can't\npull a G*ku on him and hope he turns\ngood."	
	),
	"win_barion_18" :  Message.new(
		barionName, white, barionSprite,
		"STOP BICKERING AND JUST KILL ME\nALREADY! I have been humiliated\nenough!"
	),
	"win_barion_19" :  Message.new(
		redName, red, redSprite,
		"Death is the easy way out. But I\nMIGHT have an idea."			
	),
	"win_barion_20" :  Message.new(
		redName, red, redSprite,
		"... a deliciously, evil idea - almost\n" + blueName + "-core level of cruel."	
	),
	"win_barion_21" :  Message.new(
		blueName, blue, blueSprite,
		"You have my attention."	
	),
	"win_barion_22" :  Message.new(
		redName, red, redSprite,
		"Princess... huh, no, " + greenName + "? Would you\nbe able to drain his energy core in a\nway it would never recover?"		
	),
	"win_barion_23" : Message.new(
		blueName, blue, blueSprite,
		"Now you are speaking my language."			
	),
	"win_barion_24" : Message.new(
		greenName, green, greenSprite,
		"I... would be able to, yes...?"	
	),
	"win_barion_25" : Message.new(
		barionName, white, barionSprite,
		"!!!"		
	),
	"win_barion_26" :  Message.new(
		redName, red, redSprite,
		"Now, what if Prince Valium here was\nforced to stay on Earth..."	
	),
	"win_barion_27" :  Message.new(
		redName, red, redSprite,
		"... and work part-time odd jobs for\nthe rest of his life, under our watch?"	
	),
	"win_barion_28" :  Message.new(
		yellowName, yellow, yellowSprite,
		"I like the sound of it."	
	),
	"win_barion_29" :  Message.new(
		magentaName, magenta, magentaSprite,
		"Perfectly unhinged."		
	),
	"win_barion_30" :  Message.new(
		blueName, blue, blueSprite,
		"Absolutely delicious."			
	),
	"win_barion_31" : Message.new(
		barionName, white, barionSprite,
		"D... DON'T YOU DARE! I AM A PRINCE! I\nHAVE A DIGNITY!"		
	),
	"win_barion_32" :  Message.new(
		redName, red, redSprite,
		"Not anymore."	
	),
	"win_barion_33" : Message.new(
		barionName, white, barionSprite,
		"GGGGGGG!"		
	),
	"win_barion_34" :  Message.new(
		redName, red, redSprite,
		greenName + ", please... for one last time...\nwork your magic."	
	),
	"win_barion_35" : Message.new(
		greenName, green, greenSprite,
		"... alright. Let's do it."
	),
	"win_barion_36" : Message.new(
		barionName, white, barionSprite,
		"NOOOOOOOOOOHHHH! GGGGAAAAAAAAH!"		
	),
	"win_barion_37" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Huh, he passed out."	
	),
	"win_barion_38" :  Message.new(
		blueName, blue, blueSprite,
		"Imagine being forced to work minimum\nwage fast food jobs for the rest of\nyour life on an alien planet."			
	),
	"win_barion_39" :  Message.new(
		blueName, blue, blueSprite,
		"I would pass out too."			
	),
	"win_barion_40" :  Message.new(
		yellowName, yellow, yellowSprite,
		"You know what, fair. Sucks to be him."	
	),
	"win_barion_41" :  Message.new(
		greenName, green, greenSprite,
		"Huh... " + redName +"? About that \"becoming\nyour wife\" part...?"	
	),
	"win_barion_42" :  Message.new(
		magentaName, magenta, magentaSprite,
		"(OH NO NONONONO!!!!)"		
	),
	"win_barion_43" :  Message.new(
		greenName, green, greenSprite,
		"Were you... serious?"	
	),
	"win_barion_44" :  Message.new(
		redName, red, redBlush,
		"..."
	),
	"win_barion_45" :  Message.new(
		redName, red, redBlush,
		"... I have... huh, been carried a bit by the circumstances, b... but..."
	),
	"win_barion_46" :  Message.new(
		redName, red, redBlush,
		"Y... y... ye... yes?"
	),
	"win_barion_47" :  Message.new(
		greenName, green, greenSprite,
		"I... see."	
	),
	"win_barion_48" :  Message.new(
		greenName, green, greenSprite,
		"I... need to take some time to think\nabout it. I'm a little bit...\noverwhelmed."	
	),
	"win_barion_49" :  Message.new(
		redName, red, redBlush,
		"Yes, that's... perfectly\nunderstandable."
	),
	"win_barion_50" :  Message.new(
		greenName, green, greenSprite,
		"Still, tomorrow I would love to go\nand see that big lake you have told\nme about."	
	),
	"win_barion_51" :  Message.new(
		greenName, green, greenSprite,
		"Maybe... even learn how to swim? So,\nhuh..."	
	),
	"win_barion_52" :  Message.new(
		greenName, green, greenSprite,
		"Would you come with me? If... if you\nhave time, I mean!"	
	),
	"win_barion_53" :  Message.new(
		redName, red, redBlush,
		"!!!"
	),
	"win_barion_54" : Message.new(
		yellowName, yellow, yellowSprite,
		"(YES! SAY YES!)"	
	),
	"win_barion_55" :  Message.new(
		magentaName, magenta, magentaSprite,
		"(THE ANSWER IS YES, BOSS!)"		
	),
	"win_barion_56" : Message.new(
		blueName, blue, blueSprite,
		"(FOR HECK'S SAKE, SAY YES, " + redName.to_upper() + "! NOW!)"		
	),
	"win_barion_57" :  Message.new(
		redName, red, redSprite,
		"YES, I'D LOVE TO!"
	),
	"win_barion_58" :  Message.new(
		greenName, green, greenSprite,
		"!!! " + redName + "...!"	
	),
	"win_barion_59" :  Message.new(
		magentaName, magenta, magentaSprite,
		"(SHE HUGGED HER! " + greenName.to_upper() + " HUGGED HER!)"		
	),
	"win_barion_60" :  Message.new(
		magentaName, magenta, magentaSprite,
		"(I'M LEGIT SQUEEING INTERNALLY!)"		
	),
	"win_barion_61" : Message.new(
		blueName, blue, blueSprite,
		"(I'M CRYING INTERNALLY, FOR HOW DENSE\nBOTH OF THEM ARE!)"		
	),
	"win_barion_62" : Message.new(
		blueName, blue, blueSprite,
		"(BUT I'M HAPPY FOR THEM, FOR ONCE!)"		
	),
	"win_barion_63" :  Message.new(
		yellowName, yellow, yellowSprite,
		"Well, gals? I think we've earned some\ntime off!"	
	),
	"win_barion_65" :  Message.new(
		magentaName, magenta, magentaSprite,
		"You do the honors, boss!"	
	),
	"win_barion_66" :  Message.new(
		redName, red, redSprite,
		"Then... Star Guardians?"
	),
	"win_barion_67" :  Message.new(
		redName, red, redSprite,
		"LET'S CELEBRATE!"
	),
}


var bossVictoryMessages : Dictionary = {
	-2 : [
		messages["story_intro_1"], messages["story_intro_2"], messages["story_intro_3"],
		messages["story_intro_4"], messages["story_intro_5"], messages["story_intro_6"],
		messages["story_intro_7"], messages["story_intro_8"], messages["story_intro_9"],
		messages["story_intro_10"], 
		"white woosh", 
		"start music menu", 
		"transform characters", 
		"show party UI", 
		messages["story_intro_11"],
		messages["story_intro_12"]
		],
	0 : [messages["win_kachukko_1"], messages["win_kachukko_2"], messages["win_kachukko_3"],
		messages["win_kachukko_4"], messages["win_kachukko_5"], messages["win_kachukko_6"],
		messages["win_kachukko_7"], messages["win_kachukko_8"], messages["win_kachukko_9"],
		messages["win_kachukko_10"], messages["win_kachukko_11"], messages["win_kachukko_12"],
		messages["win_kachukko_13"], messages["win_kachukko_14"], messages["win_kachukko_15"]
		],
	1 : [messages["win_buramba_1"], messages["win_buramba_2"], messages["win_buramba_3"],
		messages["win_buramba_4"], messages["win_buramba_5"], messages["win_buramba_6"],
		messages["win_buramba_7"], messages["win_buramba_8"], messages["win_buramba_9"],
		messages["win_buramba_10"], messages["win_buramba_11"], messages["win_buramba_12"],
		messages["win_buramba_13"],
		],
	2 : [messages["win_zawaspu_1"], messages["win_zawaspu_2"], messages["win_zawaspu_3"],
		messages["win_zawaspu_4"], messages["win_zawaspu_5"], messages["win_zawaspu_6"],
		messages["win_zawaspu_7"], messages["win_zawaspu_8"], messages["win_zawaspu_9"],
		messages["win_zawaspu_10"], messages["win_zawaspu_11"], messages["win_zawaspu_12"],
		messages["win_zawaspu_13"],
		],
	3 : [messages["win_nosferazzu_1"], messages["win_nosferazzu_2"], messages["win_nosferazzu_3"],
		messages["win_nosferazzu_4"], messages["win_nosferazzu_5"], messages["win_nosferazzu_6"],
		messages["win_nosferazzu_7"], messages["win_nosferazzu_8"], messages["win_nosferazzu_9"],
		messages["win_nosferazzu_10"], messages["win_nosferazzu_11"], messages["win_nosferazzu_12"],
		messages["win_nosferazzu_13"],
		],
	4 : [messages["win_pflanz_1"], messages["win_pflanz_2"], messages["win_pflanz_3"],
		messages["win_pflanz_4"], messages["win_pflanz_5"], messages["win_pflanz_6"],
		messages["win_pflanz_7"], messages["win_pflanz_8"], messages["win_pflanz_9"],
		messages["win_pflanz_10"], messages["win_pflanz_11"], messages["win_pflanz_12"],
		messages["win_pflanz_13"],
		],
	5 : [messages["win_becue_1"], messages["win_becue_2"], messages["win_becue_3"],
		messages["win_becue_4"], messages["win_becue_5"], messages["win_becue_6"],
		messages["win_becue_7"], messages["win_becue_8"], messages["win_becue_9"],
		messages["win_becue_10"], messages["win_becue_11"], messages["win_becue_12"],
		messages["win_becue_13"], messages["win_becue_14"], messages["win_becue_15"],
		],
	6 : [messages["win_dragato_1"], messages["win_dragato_2"], 
		messages["win_dragato_4"], #messages["win_dragato_4"], 
		messages["win_dragato_5"], messages["win_dragato_6b"],
		messages["win_dragato_7b"], messages["win_dragato_8"],
		messages["win_dragato_9"], messages["win_dragato_10b"],
		messages["win_dragato_11"], messages["win_dragato_12"], 
		messages["win_dragato_13a"], messages["win_dragato_13d"],
		messages["win_dragato_14b"], messages["win_dragato_15"],
		messages["win_dragato_15b"], messages["win_dragato_16"],
		messages["win_dragato_17"], messages["win_dragato_18b"],
		messages["win_dragato_19"], messages["win_dragato_20"],
		],
	7 : [messages["win_crawbo_1"], messages["win_crawbo_2"], 
		messages["win_crawbo_3"], messages["win_crawbo_4"], 
		messages["win_crawbo_5"], messages["win_crawbo_6"],
		messages["win_crawbo_7"], messages["win_crawbo_8"],
		messages["win_crawbo_9"], messages["win_crawbo_10"],
		messages["win_crawbo_11"], messages["win_crawbo_12"], 
		messages["win_crawbo_13"], messages["win_crawbo_14"],
		messages["win_crawbo_15"], messages["win_crawbo_16"],
		messages["win_crawbo_17"], messages["win_crawbo_18"],
		messages["win_crawbo_19"], messages["win_crawbo_20"],
		messages["win_crawbo_21"], messages["win_crawbo_22"],
		],
	106 : [messages["win_dragato_1"], messages["win_dragato_2"], 
		messages["win_dragato_4"], #messages["win_dragato_4"], 
		messages["win_dragato_5"], messages["win_dragato_6b"],
		messages["win_dragato_7b"], messages["win_dragato_8"],
		messages["win_dragato_9"], messages["win_dragato_10b"],
		messages["win_dragato_11"], messages["win_dragato_12"], 
		messages["win_dragato_13a"], messages["win_dragato_13d"],
		messages["win_dragato_14b"], messages["win_dragato_15"],
		messages["win_dragato_15b"], messages["win_dragato_16"],
		messages["win_dragato_17"], messages["win_dragato_18"],
		messages["win_dragato_19"], messages["win_dragato_20"],
		],
	99 : [messages["intro_barion_1"], messages["intro_barion_2"], 
		messages["intro_barion_3"], messages["intro_barion_4"], 
		messages["intro_barion_5"], 
		"stop music",
		messages["intro_barion_6"],
		messages["intro_barion_7"], messages["intro_barion_8"],
		"start music boss",
		"show last boss icon",
		messages["intro_barion_9"], 
		messages["intro_barion_10"], messages["intro_barion_11"], messages["intro_barion_12"], 
		messages["intro_barion_13"], messages["intro_barion_14"],
		messages["intro_barion_15"],
		messages["intro_barion_15b"], messages["intro_barion_16"],
		messages["intro_barion_17"], messages["intro_barion_18"],
		messages["intro_barion_19"], messages["intro_barion_19b"], 
		messages["intro_barion_20"],
		"stop music",
		messages["intro_barion_21"], #messages["intro_barion_22"],
		"start music battle",
		messages["intro_barion_23"], messages["intro_barion_24"],
		messages["intro_barion_25"], messages["intro_barion_26"],
		messages["intro_barion_27"], messages["intro_barion_28"],
		messages["intro_barion_29"], messages["intro_barion_30"],
		messages["intro_barion_31"], messages["intro_barion_32"],
		messages["intro_barion_33"], messages["intro_barion_34"],
		messages["intro_barion_35"]
		],
	8 : [messages["win_barion_1"], messages["win_barion_2"], 
		messages["win_barion_3"], messages["win_barion_4"],
		messages["win_barion_5"], messages["win_barion_5b"],
		messages["win_barion_6"],
		messages["win_barion_7"], messages["win_barion_8"],
		messages["win_barion_9"], messages["win_barion_10"],
		messages["win_barion_11"], messages["win_barion_12"],
		messages["win_barion_13"], messages["win_barion_14"],
		messages["win_barion_15"], messages["win_barion_16"],
		messages["win_barion_17"], messages["win_barion_18"],
		"stop music",
		messages["win_barion_19"], messages["win_barion_20"],
		messages["win_barion_21"],
		"start music boss",
		messages["win_barion_22"],
		messages["win_barion_23"], messages["win_barion_24"],
		messages["win_barion_25"], messages["win_barion_26"],
		messages["win_barion_27"], messages["win_barion_28"],
		messages["win_barion_29"], messages["win_barion_30"],
		messages["win_barion_31"], messages["win_barion_32"],
		messages["win_barion_33"], messages["win_barion_34"],
		messages["win_barion_35"], 
		"stop music",
		"white woosh", 
		"wait 1",
		messages["win_barion_36"],
		"wait 1",
		"start music menu",
		messages["win_barion_37"], messages["win_barion_38"],
		messages["win_barion_39"], messages["win_barion_40"],
		"stop music",
		messages["win_barion_41"], messages["win_barion_42"],
		messages["win_barion_43"], messages["win_barion_44"],
		messages["win_barion_45"], messages["win_barion_46"],
		messages["win_barion_48"], messages["win_barion_49"],
		messages["win_barion_50"], messages["win_barion_51"],
		messages["win_barion_52"], messages["win_barion_53"],
		messages["win_barion_54"], messages["win_barion_55"],
		messages["win_barion_56"], 
		"start music final",
		messages["win_barion_57"],
		messages["win_barion_58"], messages["win_barion_59"],
		messages["win_barion_60"], messages["win_barion_61"],
		messages["win_barion_62"], messages["win_barion_63"],
		#messages["win_barion_64"], 
		messages["win_barion_65"],
		messages["win_barion_66"], messages["win_barion_67"],
		"call credits"
		],
}

var bossDefeatMessages : Dictionary = {
	0 : [messages["defeat_kachukko_1"], messages["defeat_kachukko_2"], 
		messages["defeat_kachukko_3"], messages["defeat_kachukko_4"]],
	100 : [messages["defeat_kachukko_1"], messages["defeat_kachukko_2"], 
		messages["defeat_kachukko_3"], messages["defeat_kachukko_4b"]],
	1 : [messages["defeat_buramba_1"], messages["defeat_buramba_2"], messages["defeat_buramba_3"]],
	2 : [messages["defeat_zawaspu_1"], messages["defeat_zawaspu_2"], 
		messages["defeat_zawaspu_3b"],
		messages["defeat_zawaspu_3c"],messages["defeat_zawaspu_4"]],
	102 : [messages["defeat_zawaspu_1"], messages["defeat_zawaspu_2"], 
		messages["defeat_zawaspu_3b"],
		messages["defeat_zawaspu_3c"],messages["defeat_zawaspu_4"], 
		messages["defeat_zawaspu_4b"]],
	3 : [messages["defeat_nosferazzu_1"], messages["defeat_nosferazzu_2"], 
		messages["defeat_nosferazzu_3"], messages["defeat_nosferazzu_4"], 
		messages["defeat_nosferazzu_5"], messages["defeat_nosferazzu_6"],
		messages["defeat_nosferazzu_7"], messages["defeat_nosferazzu_8"]],
	4 : [messages["defeat_pflanz_1"], messages["defeat_pflanz_2"], 
		messages["defeat_pflanz_3"], messages["defeat_pflanz_4"], 
		messages["defeat_pflanz_5"], messages["defeat_pflanz_6"]],
	105 : [messages["defeat_becue_1"], messages["defeat_becue_2"], 
		messages["defeat_becue_3"], 
		messages["defeat_becue_3b"], 
		messages["defeat_becue_4"], 
		messages["defeat_becue_5"], messages["defeat_becue_6"]],
	5 : [messages["defeat_becue_1"], messages["defeat_becue_2"], 
		messages["defeat_becue_3"], 
		messages["defeat_becue_3b"],
		messages["defeat_becue_4"],
		messages["defeat_becue_4b"], 
		messages["defeat_becue_5"], messages["defeat_becue_6"]],
	6 : [messages["defeat_dragato_1"], messages["defeat_dragato_2"], 
		messages["defeat_dragato_3"], messages["defeat_dragato_4"], 
		messages["defeat_dragato_5"], messages["defeat_dragato_6"],
		messages["defeat_dragato_7"], messages["defeat_dragato_8"],
		messages["defeat_dragato_9"], messages["defeat_dragato_10"],
		messages["defeat_dragato_11"], messages["defeat_dragato_12"], 
		messages["defeat_dragato_13"], messages["defeat_dragato_14"], 
		messages["defeat_dragato_15"], messages["defeat_dragato_16"],
		],
	7 : [messages["defeat_crawbo_1"], messages["defeat_crawbo_2"], 
		messages["defeat_crawbo_3"], messages["defeat_crawbo_4"], 
		messages["defeat_crawbo_5"], messages["defeat_crawbo_6"],
		messages["defeat_crawbo_7"]
		],
	8 : [messages["defeat_barion_1"], messages["defeat_barion_2"], 
		messages["defeat_barion_3"], messages["defeat_barion_4"],
		messages["defeat_barion_5"], messages["defeat_barion_6"],
		messages["defeat_barion_7"], "increase stats",
		messages["defeat_barion_8"]],
	108 : [messages["defeat_barion_9"], messages["defeat_barion_10"], 
		messages["defeat_barion_11"], "increase stats",
		messages["defeat_barion_8"]],
}

func getBossDefeatMessageArray(bossIndex):
	if bossIndex == 0 and GlobalValues.enemyDefeated[3]:
		bossIndex += 100
	elif bossIndex == 2 and GlobalValues.enemyDefeated[1]:
		bossIndex += 100
	elif bossIndex == 5 and GlobalValues.enemyDefeated[1]:
		bossIndex += 100
	elif bossIndex == 8 and (
		GlobalValues.bossMessagesShown[8]):
		bossIndex += 100
	if bossDefeatMessages.has(bossIndex):
		return bossDefeatMessages[bossIndex]
	else:
		return []

func getBossVictoryMessageArray(bossIndex):
	if bossIndex == -2:
		return bossVictoryMessages[-2]
	var allStandardBossesDefeated = true
	if bossIndex < 8:
		for i in range(0,8):
			allStandardBossesDefeated = (
				allStandardBossesDefeated and GlobalValues.enemyDefeated[i]
				)
		if allStandardBossesDefeated:
			return bossVictoryMessages[99]
	if bossIndex == 6 and (
		GlobalValues.bossMessagesShown[3] or GlobalValues.enemyDefeated[3]):
		bossIndex += 100
	if bossVictoryMessages.has(bossIndex):
		return bossVictoryMessages[bossIndex]
	else:
		return []
