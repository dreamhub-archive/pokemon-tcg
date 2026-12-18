mob
	NPC
		Shopkeeper
			icon='Shopkeep.dmi'
			contents=list(new/obj/Packs/Base,new/obj/ThemeDecks/Blackout,new/obj/ThemeDecks/Brushfire,new/obj/ThemeDecks/Overgrowth,new/obj/ThemeDecks/Zap)
			verb
				Talk()
					set src in oview(2)
					var/i=1
					usr.InShop=1
					winset(usr,"Shop","is-visible=true")
					winset(usr,"Shop.BuyScreen",{"cells="1x[contents.len+1]""})
					usr<<output("<b>Buy</b>","Shop.BuyScreen:1,1")
					for(var/obj/I in contents)
						usr<<output(I,"Shop.BuyScreen:1,[++i]")
mob
	verb
		CloseShop()
			set hidden=1
			usr.InShop=0
			winset(usr,"Shop","is-visible=false")