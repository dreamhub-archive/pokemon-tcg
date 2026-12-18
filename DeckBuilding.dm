obj
	Deck
		var
			list/DeckList=list()

mob
	verb
		NewDeck()
			set hidden=1
			var/obj/Deck/D=new/obj/Deck
			src.Decks+=D
			src.contents+=D
			D.name=input("What would you like to call your new deck?","Name")as text
			if(!D.name)
				D.name="Deck #[src.Decks.len]"
			src<<"Your new deck will be called {[D.name]}!"
			src.CurrentDeck=D
			UpdateDeckBuilder()
		LoadDeck()
			set hidden=1
			var/obj/Deck/D=input("Which deck would you like to load?","Load")in Decks
			src<<"You have loaded {[D]}!"
			src.CurrentDeck=D
			UpdateDeckBuilder()
		DeleteDeck()
			set hidden=1
			var/obj/Deck/D=input("Which deck would you like to delete?","Delete")in Decks
			switch(input("Are you really sure you want to delete this deck? All cards in this deck will return to your trunk...","Delete")in list("Yes","No"))
				if("Yes")
					for(var/obj/Cards/C in D.DeckList)
						usr.Trunk+=C
						D.DeckList-=C
						C.InTrunk=1
						C.InDeck=0
						usr.UpdateTrunk()
						if(usr.CurrentDeck==D)
							usr.CurrentDeck=null
							usr<<output(null,"Collection.DeckBuilder")
						del(D)