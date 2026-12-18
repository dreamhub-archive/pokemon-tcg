mob
	verb
		Open_Collection()
			if(InBattle)
				src<<"You cannot open your collection in the middle of a battle!"
			else
				winset(src,"Collection","is-visible=true")
				UpdateTrunk()
				UpdateDeckBuilder()
		ShowAll()
			set hidden=1
			SQuery=""
			UpdateTrunk()
		Search()
			set hidden=1
			SQuery=input("Name the card you would like to search for...","Search")as text
			UpdateTrunk()
	proc
		UpdateTrunk()
			var/i=1
			winset(src,"Collection.Trunk",{"cells="null""})
			if(!SQuery)
				winset(src,"Collection.Trunk",{"cells="1x[Trunk.len+1]""})
				src<<output("<b>Cards</b>","Collection.Trunk:1,1")
				for(var/obj/Cards/I in Trunk)
					src<<output(I,"Collection.Trunk:1,[++i]")
			else
				var/list/Query=list()
				for(var/obj/Cards/I in Trunk)
					if(I.name=="[SQuery]")
						Query+=I
				winset(src,"Collection.Trunk",{"cells="1x[Query.len+1]""})
				src<<output("<b>Cards</b>","Collection.Trunk:1,1")
				for(var/obj/Cards/A in Query)
					src<<output(A,"Collection.Trunk:1,[++i]")
		UpdateDeck()
			var/i=0
			var/obj/GDeck/G=GDeck
			var/CardNum=G.Cards.len
			winset(src,"Deck.SDeck",{"cells="null""})
			winset(src,"Deck.SDeck",{"cells="10x7""})
			src<<output("<b>Cards: [CardNum]</b>","Deck.SDeck:1,1")
			for(var/obj/Cards/I in G.Cards)
				i++
				if(i<=10)
					src<<output(I,"Deck.SDeck:[i],2")
				if(i>10&&i<=20)
					src<<output(I,"Deck.SDeck:[i-10],3")
				if(i>20&&i<=30)
					src<<output(I,"Deck.SDeck:[i-20],4")
				if(i>30&&i<=40)
					src<<output(I,"Deck.SDeck:[i-30],5")
				if(i>40&&i<=50)
					src<<output(I,"Deck.SDeck:[i-40],6")
				if(i>50&&i<=60)
					src<<output(I,"Deck.SDeck:[i-50],7")
		UpdateDeckBuilder()
			var/i=0
			var/obj/Deck/D=CurrentDeck
			var/CardNum=D.DeckList.len
			winset(src,"Collection.DeckBuilder",{"cells="null""})
			winset(src,"Collection.DeckBuilder",{"cells="10x7""})
			src<<output("<b>Cards: [CardNum]</b>","Collection.DeckBuilder:1,1")
			for(var/obj/Cards/I in D.DeckList)
				i++
				if(i<=10)
					src<<output(I,"Collection.DeckBuilder:[i],2")
				if(i>10&&i<=20)
					src<<output(I,"Collection.DeckBuilder:[i-10],3")
				if(i>20&&i<=30)
					src<<output(I,"Collection.DeckBuilder:[i-20],4")
				if(i>30&&i<=40)
					src<<output(I,"Collection.DeckBuilder:[i-30],5")
				if(i>40&&i<=50)
					src<<output(I,"Collection.DeckBuilder:[i-40],6")
				if(i>50&&i<=60)
					src<<output(I,"Collection.DeckBuilder:[i-50],7")
		UpdateHand()
			var/i=0
			winset(src,"Battle.YHand",{"cells="null""})
			winset(src,"Battle.YHand",{"cells="[Hand.len]x1""})
			for(var/obj/Cards/I in Hand)
				src<<output(I,"Battle.YHand:[++i],1")
		UpdateOHand()
			var/i=0
			var/mob/O=src.Opponent
			winset(src,"Battle.OHand",{"cells="null""})
			winset(src,"Battle.OHand",{"cells="[O.Hand.len]x1""})
			for(var/obj/Cards/I in O.Hand)
				var/obj/H=new/obj/HandBack
				src<<output(H,"Battle.OHand:[++i],1")
		UpdateGrave()
			var/i=0
			var/obj/Cards/C = usr.Grave[Grave.len]
			usr<<output(C,"Battle.YGrave:1,1")
			winset(src,"Graveyard.SGrave",{"cells="null""})
			winset(src,"Graveyard.SGrave",{"cells="[Grave.len]x1""})
			for(var/obj/Cards/I in Grave)
				src<<output(I,"Graveyard.SGrave:[++i],1")
		UpdateOGrave()
			var/i=0
			var/mob/O=src.Opponent
			var/obj/Cards/C = O.Grave[O.Grave.len]
			usr<<output(C,"Battle.OGrave:1,1")
			winset(src,"Graveyard.SGrave",{"cells="null""})
			winset(src,"Graveyard.SGrave",{"cells="[O.Grave.len]x1""})
			for(var/obj/Cards/I in O.Grave)
				src<<output(I,"Graveyard.SGrave:[++i],1")
		UpdatePrize()
			var/i=0
			winset(src,"Battle.YPrize",{"cells="null""})
			winset(src,"Battle.YPrize",{"cells="2x3""})
			for(var/obj/Cards/I in usr.Prizes)
				var/obj/Prize_Card/P=new/obj/Prize_Card
				usr.contents+=P
				P.Owner=usr
				P.Prize=I
				i++
				if(i<=2)
					src<<output(P,"Battle.YPrize:[i],1")
				if(i>2&&i<=4)
					src<<output(P,"Battle.YPrize:[i-2],2")
				if(i>4&&i<=6)
					src<<output(P,"Battle.YPrize:[i-4],3")
		UpdateOPrize()
			var/i=0
			var/mob/M=usr.Opponent
			winset(src,"Battle.OPrize",{"cells="null""})
			winset(src,"Battle.OPrize",{"cells="2x3""})
			for(var/obj/Cards/I in M.Prizes)
				var/obj/Prize_Card/P=new/obj/Prize_Card
				i++
				if(i<=2)
					src<<output(P,"Battle.OPrize:[i],1")
				if(i>2&&i<=4)
					src<<output(P,"Battle.OPrize:[i-2],2")
				if(i>4&&i<=6)
					src<<output(P,"Battle.OPrize:[i-4],3")
		UpdateBench()
			var/i=0
			winset(src,"Battle.YBench",{"cells="null""})
			winset(src,"Battle.YBench",{"cells="[Bench.len]x1""})
			for(var/obj/Cards/I in Bench)
				src<<output(I,"Battle.YBench:[++i],1")
		UpdateOBench()
			var/i=0
			var/mob/M=src.Opponent
			winset(src,"Battle.OBench",{"cells="null""})
			winset(src,"Battle.OBench",{"cells="[M.Bench.len]x1""})
			for(var/obj/Cards/I in M.Bench)
				src<<output(I,"Battle.OBench:[++i],1")