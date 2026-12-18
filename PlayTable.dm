turf
	PlayTable
		icon='Table.dmi'
		density=1
		var
			InUse=0
			Player1
			Player2
		verb
			Play()
				set src in oview(1)
				if(InUse)
					usr<<"This table is in use..."
					return
				else
					if(!Player2)
						if(!Player1)
							Player1=usr
							usr<<"You have begun waiting for another player..."
						else
							var/mob/M=Player1
							Player2=usr
							usr.Opponent=M
							M.Opponent=usr
							InUse=1
							usr.Table=src
							M.Table=src
							world<<"The match between [M] and [usr] has begun!"
							usr.SetupGame()
							M.SetupGame()
		DblClick()
			if(InUse)
				usr<<"This table is in use..."
				return
			else
				if(!Player2)
					if(!Player1)
						Player1=usr
						usr<<"You have begun waiting for another player..."
					else
						var/mob/M=Player1
						Player2=usr
						usr.Opponent=M
						M.Opponent=usr
						InUse=1
						usr.Table=src
						M.Table=src
						world<<"The match between [M] and [usr] has begun!"
						usr.SetupGame()
						M.SetupGame()
obj
	HandBack
		name="Pokemon Card"
		icon='PokeBack.dmi'
	Prize_Card
		icon='PokeBack.dmi'
		var
			Prize
		DblClick()
			if(Owner==usr)
				if(usr.InBattle)
					switch(input(usr,"Would you like to take this prize card?")in list("Yes","No"))
						if("Yes")
							usr.Hand+=Prize
							usr.Prizes-=Prize
							usr.UpdatePrize()
							var/mob/M=usr.Opponent
							M.UpdateOPrize()
							usr.UpdateHand()
							usr.UpdateOHand()
							usr<<output("You take a prize card!","Battle.Log")
							M<<output("[M] takes a prize card!","Battle.Log")
							del(src)
obj
	ODeck
		name="Their Deck"
		icon='PokeBack.dmi'
	GDeck
		var
			list
				Cards=list()
		name="Your Deck"
		icon='PokeBack.dmi'
		DblClick()
			if(Owner==usr)
				if(usr.InBattle)
					switch(input(usr,"What would you like to do?","Options")in list("1: Draw Card","2: Shuffle","3: Search Deck","4: Set Prize Cards","5: Cancel"))
						if("1: Draw Card")
							usr.Draw()
						if("2: Shuffle")
							usr.Shuffle()
						if("3: Search Deck")
							var/mob/M=usr.Opponent
							winset(usr,"Deck","is-visible=true")
							usr<<output("[usr] begins searching his deck!","Battle.Log")
							M<<output("[usr] begins searching his deck!","Battle.Log")
							usr.UpdateDeck()
						if("4: Set Prize Cards")
							var/n=input("How many prize cards do you want to set?")as num
							if(n<=6)
								var/i=0
								while(i<n)
									var/obj/Cards/C=pick(Cards)
									usr.Prizes+=C
									i++
							var/mob/M=usr.Opponent
							usr.UpdatePrize()
							M.UpdateOPrize()
mob
	proc
		SetupGame()
			winset(src,"Battle","is-visible=true")
			src.UpdateHand()
			src.UpdateOHand()
			var/obj/Deck/D = src.CurrentDeck
			var/obj/GDeck/G=new/obj/GDeck
			var/obj/ODeck/O=new/obj/ODeck
			src.contents+=G
			G.Owner=src
			for(var/obj/Cards/C in D.DeckList)
				var/obj/Cards/CC = new C.type
				CC.IsCopy=1
				CC.InDeck=1
				G.Cards+=CC
				G.contents+=CC
				CC.Owner=src
			src.GDeck=G
			src.InBattle=1
			winset(src,"Battle.YDeck",{"cells="1x2""})
			src<<output(G,"Battle.YDeck:1,1")
			winset(src,"Battle.ODeck",{"cells="1x2""})
			src<<output(O,"Battle.ODeck:1,1")
			src<<output(null,"Battle.Log")
mob
	verb
		DrawCard()
			set hidden=1
			Draw()
		FlipCoin()
			set hidden=1
			var/mob/M = src.Opponent
			if(prob(50))
				usr<<output("[src] flips a coin and it lands on heads...","Battle.Log")
				M<<output("[src] flips a coin and it lands on heads...","Battle.Log")
			else
				usr<<output("[src] flips a coin and it lands on tails...","Battle.Log")
				M<<output("[src] flips a coin and it lands on tails...","Battle.Log")
		ShuffleDeck()
			set hidden=1
			Shuffle()
		StartGame()
			set hidden=1
			Shuffle()
			Draw()
			Draw()
			Draw()
			Draw()
			Draw()
			Draw()
			Draw()
		EndGame()
			set hidden=1
			var/turf/PlayTable/T=usr.Table
			var/mob/M=usr.Opponent
			T.InUse=0
			T.Player1=null
			T.Player2=null
			world<<"The match between [usr] and [M] has ended!"
			usr.Reset()
			M.Reset()
		CloseDeck()
			set hidden=1
			Shuffle()
mob
	proc
		Draw()
			var/obj/GDeck/D = usr.GDeck
			var/mob/O = usr.Opponent
			if(!O)return
			if(!D.Cards.len)return
			var/obj/Cards/C = D.Cards[D.Cards.len]
			D.Cards-=C
			usr.Hand+=C
			C.InDeck=0
			C.InHand=1
			usr<<output("You draw a card!","Battle.Log")
			O<<output("[usr] draws a card!","Battle.Log")
			usr.UpdateHand()
			O.UpdateOHand()
		Shuffle()
			var/obj/GDeck/D = usr.GDeck
			var/mob/O = usr.Opponent
			for(var/i=1 to D.Cards.len)
				D.Cards.Swap(i, rand(1, D.Cards.len))
			usr<<output("You shuffle your deck!","Battle.Log")
			O<<output("[usr] shuffles his/her deck!","Battle.Log")
		Reset()
			winset(usr,"Battle","is-visible=false")
			usr.InBattle=0
			for(var/obj/Cards/C in usr.Hand)
				usr.Hand-=C
			del(usr.GDeck)
