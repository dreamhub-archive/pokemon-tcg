obj
	var
		Rarity=""
		Num
		InTrunk=0
		InDeck=0
		InHand=0
		InPlay=0
		InGrave=0
		Owner
		Type
		Amount=0
		IsCopy=0
		Dmg=0
		list
			Attachments=list()
obj
	Cards
		BaseSet
			Pokemon
				Type="Pokemon"
				Alakazam
					icon='1.jpg'
					Rarity="H"
				Blastoise
					icon='2.jpg'
					Rarity="H"
				Chansey
					icon='3.jpg'
					Rarity="H"
				Charizard
					icon='4.jpg'
					Rarity="H"
				Clefairy
					icon='5.jpg'
					Rarity="H"
				Gyarados
					icon='6.jpg'
					Rarity="H"
				Hitmonchan
					icon='7.jpg'
					Rarity="H"
				Machamp
					icon='8.jpg'
					Rarity="H"
				Magneton
					icon='9.jpg'
					Rarity="H"
				Mewtwo
					icon='10.jpg'
					Rarity="H"
				Nidoking
					icon='11.jpg'
					Rarity="H"
				Ninetales
					icon='12.jpg'
					Rarity="H"
				Poliwrath
					icon='13.jpg'
					Rarity="H"
				Raichu
					icon='14.jpg'
					Rarity="H"
				Venusaur
					icon='15.jpg'
					Rarity="H"
				Zapdos
					icon='16.jpg'
					Rarity="H"
				Beedrill
					icon='17.jpg'
					Rarity="R"
				Dragonair
					icon='18.jpg'
					Rarity="R"
				Dugtrio
					icon='19.jpg'
					Rarity="R"
				Electabuzz
					icon='20.jpg'
					Rarity="R"
				Electrode
					icon='21.jpg'
					Rarity="R"
				Pidgeotto
					icon='22.jpg'
					Rarity="R"
				Arcanine
					icon='23.jpg'
					Rarity="U"
				Charmeleon
					icon='24.jpg'
					Rarity="U"
				Dewgong
					icon='25.jpg'
					Rarity="U"
				Dratini
					icon='26.jpg'
					Rarity="U"
				Farfetchd
					name="Farfetch'd"
					icon='27.jpg'
					Rarity="U"
				Growlithe
					icon='28.jpg'
					Rarity="U"
				Haunter
					icon='29.jpg'
					Rarity="U"
				Ivysaur
					icon='30.jpg'
					Rarity="U"
				Jynx
					icon='31.jpg'
					Rarity="U"
				Kadabra
					icon='32.jpg'
					Rarity="U"
				Kakuna
					icon='33.jpg'
					Rarity="U"
				Machoke
					icon='34.jpg'
					Rarity="U"
				Magikarp
					icon='35.jpg'
					Rarity="U"
				Magmar
					icon='36.jpg'
					Rarity="U"
				Nidorino
					icon='37.jpg'
					Rarity="U"
				Poliwhirl
					icon='38.jpg'
					Rarity="U"
				Porygon
					icon='39.jpg'
					Rarity="U"
				Raticate
					icon='40.jpg'
					Rarity="U"
				Seel
					icon='41.jpg'
					Rarity="U"
				Wartortle
					icon='42.jpg'
					Rarity="U"
				Abra
					icon='43.jpg'
					Rarity="C"
				Bulbasaur
					icon='44.jpg'
					Rarity="C"
				Caterpie
					icon='45.jpg'
					Rarity="C"
				Charmander
					icon='46.jpg'
					Rarity="C"
				Diglett
					icon='47.jpg'
					Rarity="C"
				Doduo
					icon='48.jpg'
					Rarity="C"
				Drowzee
					icon='49.jpg'
					Rarity="C"
				Gastly
					icon='50.jpg'
					Rarity="C"
				Koffing
					icon='51.jpg'
					Rarity="C"
				Machop
					icon='52.jpg'
					Rarity="C"
				Magnemite
					icon='53.jpg'
					Rarity="C"
				Metapod
					icon='54.jpg'
					Rarity="C"
				NidoranM
					name="Nidoran (M)"
					icon='55.jpg'
					Rarity="C"
				Onix
					icon='56.jpg'
					Rarity="C"
				Pidgey
					icon='57.jpg'
					Rarity="C"
				Pikachu
					icon='58.jpg'
					Rarity="C"
				Poliwag
					icon='59.jpg'
					Rarity="C"
				Ponyta
					icon='60.jpg'
					Rarity="C"
				Rattata
					icon='61.jpg'
					Rarity="C"
				Sandshrew
					icon='62.jpg'
					Rarity="C"
				Squirtle
					icon='63.jpg'
					Rarity="C"
				Starmie
					icon='64.jpg'
					Rarity="C"
				Staryu
					icon='65.jpg'
					Rarity="C"
				Tangela
					icon='66.jpg'
					Rarity="C"
				Voltorb
					icon='67.jpg'
					Rarity="C"
				Vulpix
					icon='68.jpg'
					Rarity="C"
				Weedle
					icon='69.jpg'
					Rarity="C"
				Clefairy_Doll
					icon='70.jpg'
					Rarity="R"
			Trainer
				Type="Trainer"
				Computer_Search
					icon='71.jpg'
					Rarity="R"
				Devolution_Spray
					icon='72.jpg'
					Rarity="R"
				Impostor_Professor_Oak
					icon='73.jpg'
					Rarity="R"
				Item_Finder
					icon='74.jpg'
					Rarity="R"
				Lass
					icon='75.jpg'
					Rarity="R"
				Pokemon_Breeder
					icon='76.jpg'
					Rarity="R"
				Pokemon_Trader
					icon='77.jpg'
					Rarity="R"
				Scoop_Up
					icon='78.jpg'
					Rarity="R"
				Super_Energy_Removal
					icon='79.jpg'
					Rarity="R"
				Defender
					icon='80.jpg'
					Rarity="U"
				Energy_Retrieval
					icon='81.jpg'
					Rarity="U"
				Full_Heal
					icon='82.jpg'
					Rarity="U"
				Maintenance
					icon='83.jpg'
					Rarity="U"
				PlusPower
					icon='84.jpg'
					Rarity="U"
				Pokemon_Center
					icon='85.jpg'
					Rarity="U"
				Pokemon_Flute
					icon='86.jpg'
					Rarity="U"
				Professor_Oak
					icon='87.jpg'
					Rarity="U"
				Pokedex
					icon='88.jpg'
					Rarity="U"
				Revive
					icon='89.jpg'
					Rarity="U"
				Super_Potion
					icon='90.jpg'
					Rarity="U"
				Bill
					icon='91.jpg'
					Rarity="C"
				Energy_Removal
					icon='92.jpg'
					Rarity="C"
				Gust_of_Wind
					icon='93.jpg'
					Rarity="C"
				Potion
					icon='94.jpg'
					Rarity="C"
				Switch
					icon='95.jpg'
					Rarity="C"
			Energy
				Type="Energy"
				Double_Colorless_Energy
					icon='96.jpg'
					Rarity="U"
				Fighting_Basic_Energy
					icon='97.jpg'
					Rarity="C"
				Fire_Basic_Energy
					icon='98.jpg'
					Rarity="C"
				Grass_Basic_Energy
					icon='99.jpg'
					Rarity="C"
				Lightning_Basic_Energy
					icon='100.jpg'
					Rarity="C"
				Psychic_Basic_Energy
					icon='101.jpg'
					Rarity="C"
				Water_Basic_Energy
					icon='102.jpg'
					Rarity="C"
		MouseDrag(src_object,over_object,src_location,over_location,src_control,over_control,params)
			var/icon/I = new(src.icon,src.icon_state)
			mouse_drag_pointer = I
		MouseDrop(over_object=src,src_location,over_location, src_control,over_control,params)
			if(!IsCopy)
				if(InTrunk)
					if(src_control == "Collection.Trunk")
						if(over_control == "Collection.DeckBuilder")
							var/obj/Deck/D=usr.CurrentDeck
							if(D.DeckList.len<60)
								usr.Trunk-=src
								D.DeckList+=src
								InTrunk=0
								InDeck=1
								usr.UpdateTrunk()
								usr.UpdateDeckBuilder()
								return
				if(InDeck)
					if(src_control == "Collection.DeckBuilder")
						if(over_control == "Collection.Trunk")
							var/obj/Deck/D=usr.CurrentDeck
							usr.Trunk+=src
							D.DeckList-=src
							InTrunk=1
							InDeck=0
							usr.UpdateTrunk()
							usr.UpdateDeckBuilder()
							return
			if(Owner==usr)
				if(InDeck)
					if(src_control == "Deck.SDeck")
						if(Owner==usr)
							if(over_control == "Battle.YHand")
								var/mob/M=usr.Opponent
								var/obj/GDeck/G=usr.GDeck
								G.Cards-=src
								usr.Hand+=src
								usr<<output("You add [src] to your hand from your deck!","Battle.Log")
								M<<output("[usr] adds [src] to their hand from their deck!","Battle.Log")
								usr.UpdateDeck()
								src.InHand=1
								src.InDeck=0
								usr.UpdateHand()
								M.UpdateOHand()
				if(InHand)
					if(Type=="Pokemon")
						if(src_control == "Battle.YHand")
							if(over_control == "Battle.YActive")
								if(!usr.Active)
									var/mob/M=usr.Opponent
									usr.Active=src
									usr.Hand-=src
									winset(usr,"Battle.YActive",{"cells="null""})
									winset(usr,"Battle.YActive",{"cells="1x1""})
									usr << output(src,"Battle.YActive:1,1")
									winset(M,"Battle.OActive",{"cells="null""})
									winset(M,"Battle.OActive",{"cells="1x1""})
									M << output(src,"Battle.OActive:1,1")
									src.InHand=0
									src.InPlay=1
									usr.UpdateHand()
									M.UpdateOHand()
									return
							if(over_control == "Battle.YBench")
								var/mob/M=usr.Opponent
								usr.Hand-=src
								usr.Bench+=src
								usr.UpdateBench()
								M.UpdateOBench()
								src.InHand=0
								src.InPlay=1
								usr.UpdateHand()
								M.UpdateOHand()
								return
							if(over_control == "Battle.YDeck")
								var/obj/GDeck/D = usr.GDeck
								var/mob/O = usr.Opponent
								usr.Hand-=src
								D.Cards+=src
								src.InDeck=1
								src.InHand=0
								usr<<output("You put [src] on the top of your deck!","Battle.Log")
								O<<output("[usr] sends [src] from their hand to the top of the deck!","Battle.Log")
								usr.UpdateHand()
								O.UpdateOHand()
							if(over_control == "Battle.YGrave")
								var/mob/O = usr.Opponent
								usr.Hand-=src
								usr.Grave+=src
								src.InGrave=1
								src.InHand=0
								usr<<output("You put [src] into your discard pile!","Battle.Log")
								O<<output("[usr] puts [src] in his discard pile!","Battle.Log")
								winset(usr,"Battle.YGrave",{"cells="null""})
								winset(usr,"Battle.YGrave",{"cells="1x1""})
								usr << output(src,"Battle.YGrave:1,1")
								winset(O,"Battle.OGrave",{"cells="null""})
								winset(O,"Battle.OGrave",{"cells="1x1""})
								O << output(src,"Battle.OGrave:1,1")
								usr.UpdateHand()
								O.UpdateOHand()
								return
					if(Type=="Energy"||Type=="Trainer")
						if(src_control == "Battle.YHand")
							if(over_control == "Battle.YDeck")
								var/obj/GDeck/D = usr.GDeck
								var/mob/O = usr.Opponent
								usr.Hand-=src
								D.Cards+=src
								src.InDeck=1
								src.InHand=0
								usr<<output("You put [src] on the top of your deck!","Battle.Log")
								O<<output("[usr] sends [src] from their hand to the top of the deck!","Battle.Log")
								usr.UpdateHand()
								O.UpdateOHand()
							if(over_control == "Battle.YGrave")
								var/mob/O = usr.Opponent
								usr.Hand-=src
								usr.Grave+=src
								src.InGrave=1
								src.InHand=0
								usr<<output("You put [src] into your discard pile!","Battle.Log")
								O<<output("[usr] puts [src] in his discard pile!","Battle.Log")
								winset(usr,"Battle.YGrave",{"cells="null""})
								winset(usr,"Battle.YGrave",{"cells="1x1""})
								usr << output(src,"Battle.YGrave:1,1")
								winset(O,"Battle.OGrave",{"cells="null""})
								winset(O,"Battle.OGrave",{"cells="1x1""})
								O << output(src,"Battle.OGrave:1,1")
								usr.UpdateHand()
								O.UpdateOHand()
								return
				if(InPlay)
					if(Type=="Pokemon")
						if(src_control == "Battle.YBench")
							if(over_control == "Battle.YActive")
								if(!usr.Active)
									var/mob/M=usr.Opponent
									usr.Active=src
									usr.Bench-=src
									winset(usr,"Battle.YActive",{"cells="null""})
									winset(usr,"Battle.YActive",{"cells="1x1""})
									usr << output(src,"Battle.YActive:1,1")
									winset(M,"Battle.OActive",{"cells="null""})
									winset(M,"Battle.OActive",{"cells="1x1""})
									M << output(src,"Battle.OActive:1,1")
									usr.UpdateBench()
									M.UpdateOBench()
									return
							if(over_control == "Battle.YHand")
								var/mob/M=usr.Opponent
								usr.Bench-=src
								usr.Hand+=src
								usr.UpdateBench()
								M.UpdateOBench()
								src.InHand=1
								src.InPlay=0
								usr.UpdateHand()
								M.UpdateOHand()
								return
							if(over_control == "Battle.YGrave")
								var/mob/O = usr.Opponent
								usr.Bench-=src
								usr.Grave+=src
								for(var/obj/Cards/N in src.Attachments)
									src.Attachments-=N
									usr.Grave+=N
									N.InGrave=1
									N.InPlay=0
								src.InGrave=1
								src.InPlay=0
								usr<<output("You put [src] into your discard pile!","Battle.Log")
								O<<output("[usr] puts [src] in his discard pile!","Battle.Log")
								winset(usr,"Battle.YGrave",{"cells="null""})
								winset(usr,"Battle.YGrave",{"cells="1x1""})
								usr << output(src,"Battle.YGrave:1,1")
								winset(O,"Battle.OGrave",{"cells="null""})
								winset(O,"Battle.OGrave",{"cells="1x1""})
								O << output(src,"Battle.OGrave:1,1")
								usr.UpdateBench()
								O.UpdateOBench()
								return
						if(src_control == "Battle.YActive")
							if(over_control == "Battle.YBench")
								if(usr.Active==src)
									var/mob/M=usr.Opponent
									usr.Active=null
									usr.Bench+=src
									winset(usr,"Battle.YActive",{"cells="null""})
									winset(M,"Battle.OActive",{"cells="null""})
									usr.UpdateBench()
									M.UpdateOBench()
									return
							if(over_control == "Battle.YHand")
								if(usr.Active==src)
									var/mob/M=usr.Opponent
									usr.Active=null
									usr.Hand+=src
									winset(usr,"Battle.YActive",{"cells="null""})
									winset(M,"Battle.OActive",{"cells="null""})
									src.InHand=1
									src.InPlay=0
									usr.UpdateHand()
									M.UpdateOHand()
									return
							if(over_control == "Battle.YGrave")
								if(usr.Active==src)
									var/mob/O = usr.Opponent
									usr.Active=null
									usr.Grave+=src
									for(var/obj/Cards/N in src.Attachments)
										src.Attachments-=N
										usr.Grave+=N
										N.InGrave=1
										N.InPlay=0
									src.InGrave=1
									src.InPlay=0
									usr<<output("You put [src] into your discard pile!","Battle.Log")
									O<<output("[usr] puts [src] in his discard pile!","Battle.Log")
									winset(usr,"Battle.YGrave",{"cells="null""})
									winset(usr,"Battle.YGrave",{"cells="1x1""})
									usr << output(src,"Battle.YGrave:1,1")
									winset(O,"Battle.OGrave",{"cells="null""})
									winset(O,"Battle.OGrave",{"cells="1x1""})
									O << output(src,"Battle.OGrave:1,1")
									winset(usr,"Battle.YActive",{"cells="null""})
									winset(O,"Battle.OActive",{"cells="null""})
									return
				if(InGrave)
					if(src_control == "Graveyard.SGrave")
						if(Owner==usr)
							if(over_control == "Battle.YHand")
								var/mob/M=usr.Opponent
								usr.Grave-=src
								usr.Hand+=src
								usr<<output("You add [src] to your hand from your discard pile!","Battle.Log")
								M<<output("[usr] adds [src] to his hand from his discard pile!","Battle.Log")
								usr.UpdateGrave()
								src.InHand=1
								src.InPlay=0
								usr.UpdateHand()
								M.UpdateOHand()
		DblClick()
			if(!usr.OptionUp)
				usr.OptionUp=1
				if(!IsCopy)
					if(InTrunk)
						switch(input("What would you like to do?","Options")in list("1: View Card","2: Cancel"))
							if("1: View Card")
								winset(usr,"Full View","is-visible=true")
								usr << output(null,"Full View.Full")
								usr << output("<big>\icon[src]</big>","Full View.Full")
								usr.OptionUp=0
								return
							if("2: Cancel")
								usr.OptionUp=0
								return
					if(InDeck)
						switch(input("What would you like to do?","Options")in list("1: View Card","2: Cancel"))
							if("1: View Card")
								winset(usr,"Full View","is-visible=true")
								usr << output(null,"Full View.Full")
								usr << output("<big>\icon[src]</big>","Full View.Full")
								usr.OptionUp=0
								return
							if("2: Cancel")
								usr.OptionUp=0
								return
				else
					if(Owner==usr)
						if(InHand)
							if(Type=="Pokemon")
								if(!usr.Evolving)
									switch(input("What would you like to do?","Options")in list("1: View Card","2: Evolve a Pokemon","3: Cancel"))
										if("1: View Card")
											winset(usr,"Full View","is-visible=true")
											usr << output(null,"Full View.Full")
											usr << output("<big>\icon[src]</big>","Full View.Full")
											usr.OptionUp=0
											return
										if("2: Evolve a Pokemon")
											usr<<output("Double click the pokemon you want to evolve...","Battle.Log")
											usr.Evolving=src
											usr.OptionUp=0
											return
										if("3: Cancel")
											usr.OptionUp=0
											return
							if(Type=="Trainer")
								switch(input("What would you like to do?","Options")in list("1: View Card","2: Play Card","3: Cancel"))
									if("1: View Card")
										winset(usr,"Full View","is-visible=true")
										usr << output(null,"Full View.Full")
										usr << output("<big>\icon[src]</big>","Full View.Full")
										usr.OptionUp=0
										return
									if("2: Play Card")
										var/mob/O=usr.Opponent
										usr<<output("You play [src]!","Battle.Log")
										O<<output("[usr] plays [src]!","Battle.Log")
										usr.Hand-=src
										usr.Grave+=src
										src.InHand=0
										src.InGrave=1
										winset(usr,"Battle.YGrave",{"cells="null""})
										winset(usr,"Battle.YGrave",{"cells="1x1""})
										usr << output(src,"Battle.YGrave:1,1")
										winset(O,"Battle.OGrave",{"cells="null""})
										winset(O,"Battle.OGrave",{"cells="1x1""})
										O << output(src,"Battle.OGrave:1,1")
										usr.UpdateHand()
										O.UpdateOHand()
										usr.OptionUp=0
										return
									if("3: Cancel")
										usr.OptionUp=0
										return
							if(Type=="Energy")
								switch(input("What would you like to do?","Options")in list("1: View Card","2: Attach Energy","3: Cancel"))
									if("1: View Card")
										winset(usr,"Full View","is-visible=true")
										usr << output(null,"Full View.Full")
										usr << output("<big>\icon[src]</big>","Full View.Full")
										usr.OptionUp=0
										return
									if("2: Attach Energy")
										usr<<output("Double click the pokemon you want to attach this energy to...","Battle.Log")
										usr.Energy=src
										usr.OptionUp=0
										return
									if("3: Cancel")
										usr.OptionUp=0
										return
						if(InGrave)
							if(!usr.GraveOpen)
								switch(input("What would you like to do?","Options")in list("1: View Card","2: View Discard Pile","3: Cancel"))
									if("1: View Card")
										winset(usr,"Full View","is-visible=true")
										usr << output(null,"Full View.Full")
										usr << output("<big>\icon[src]</big>","Full View.Full")
										usr.OptionUp=0
										return
									if("2: View Discard Pile")
										winset(usr,"Graveyard","is-visible=true")
										usr.GraveOpen=1
										usr.UpdateGrave()
										usr.OptionUp=0
										return
									if("3: Cancel")
										usr.OptionUp=0
										return
							if(usr.GraveOpen)
								switch(input("What would you like to do?","Options")in list("1: View Card","2: Cancel"))
									if("1: View Card")
										winset(usr,"Full View","is-visible=true")
										usr << output(null,"Full View.Full")
										usr << output("<big>\icon[src]</big>","Full View.Full")
										usr.OptionUp=0
										return
									if("2: Cancel")
										usr.OptionUp=0
										return
						if(InPlay)
							if(Type=="Pokemon")
								if(!usr.Evolving&&!usr.Energy)
									switch(input("What would you like to do?","[src] Damage: [Dmg]")in list("1: View Card","2: View Attachments","3: Add/Subtract Damage","4: Cancel"))
										if("1: View Card")
											winset(usr,"Full View","is-visible=true")
											usr << output(null,"Full View.Full")
											usr << output("<big>\icon[src]</big>","Full View.Full")
											usr.OptionUp=0
											return
										if("2: View Attachments")
											if(Attachments)
												usr<<output("The attatchments on this card are...","Battle.Log")
												for(var/obj/Cards/C in Attachments)
													usr<<output("[C]","Battle.Log")
												usr.OptionUp=0
												return
											else
												usr<<output("There is nothing attached to this card...","Battle.Log")
												usr.OptionUp=0
												return
										if("3: Add/Subtract Damage")
											var/mob/M=usr.Opponent
											var/d=input(usr,"How much damage would you like to add or subtract?","Type a positive(+) number to add and a negative(-) number to subtract")as num
											src.Dmg+=d
											if(d<0)
												M<<output("[src] heals [0-d] damage!","Battle.Log")
												usr<<output("[src] heals [0-d] damage!","Battle.Log")
											if(d>0)
												M<<output("[src] takes [d] damage!","Battle.Log")
												usr<<output("[src] takes [d] damage!","Battle.Log")
											usr.OptionUp=0
											return
										if("4: Cancel")
											usr.OptionUp=0
											return
								else
									if(usr.Evolving)
										switch(alert(usr,"Would you like to evolve this pokemon?","Evolve","Yes","No"))
											if("Yes")
												var/mob/M=usr.Opponent
												var/obj/E=usr.Evolving
												var/obj/A=usr.Active
												for(var/obj/Cards/N in src.Attachments)
													src.Attachments-=N
													E.Attachments+=N
												E.Attachments+=src
												if(src==A)
													usr.Active=E
												usr.Hand-=E
												winset(usr,"Battle.YActive",{"cells="null""})
												winset(usr,"Battle.YActive",{"cells="1x1""})
												usr << output(E,"Battle.YActive:1,1")
												winset(M,"Battle.OActive",{"cells="null""})
												winset(M,"Battle.OActive",{"cells="1x1""})
												M << output(E,"Battle.OActive:1,1")
												E.InHand=0
												E.InPlay=1
												usr.Evolving=null
												usr.UpdateHand()
												M.UpdateOHand()
												usr.OptionUp=0
												return
											if("No")
												usr<<output("Evolution canceled...","Battle.Log")
												usr.Evolving=null
												usr.OptionUp=0
												return
									if(usr.Energy)
										switch(alert(usr,"Would you like to an energy to this pokemon?","Attactch","Yes","No"))
											if("Yes")
												var/mob/M=usr.Opponent
												var/obj/E=usr.Energy
												src.Attachments+=E
												usr.Hand-=E
												E.InHand=0
												E.InPlay=1
												usr.Energy=null
												usr.UpdateHand()
												M.UpdateOHand()
												usr.OptionUp=0
												return
											if("No")
												usr<<output("Attachment canceled...","Battle.Log")
												usr.Energy=null
												usr.OptionUp=0
												return
mob
	verb
		CloseGrave()
			set hidden = 1
			usr.GraveOpen=0