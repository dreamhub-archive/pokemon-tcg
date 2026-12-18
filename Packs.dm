obj
	var
		Price
obj
	Packs
		icon='Packs.dmi'
		Price=300
		var
			Cards=list()
		Base
			name="Base Pack"
			icon_state="Base"
			Cards=list(new/obj/Cards/BaseSet/Pokemon/Alakazam,new/obj/Cards/BaseSet/Pokemon/Blastoise,new/obj/Cards/BaseSet/Pokemon/Chansey,new/obj/Cards/BaseSet/Pokemon/Charizard,new/obj/Cards/BaseSet/Pokemon/Clefairy,new/obj/Cards/BaseSet/Pokemon/Gyarados,new/obj/Cards/BaseSet/Pokemon/Hitmonchan,new/obj/Cards/BaseSet/Pokemon/Machamp,new/obj/Cards/BaseSet/Pokemon/Magneton,new/obj/Cards/BaseSet/Pokemon/Mewtwo,new/obj/Cards/BaseSet/Pokemon/Nidoking,new/obj/Cards/BaseSet/Pokemon/Ninetales,new/obj/Cards/BaseSet/Pokemon/Poliwrath,new/obj/Cards/BaseSet/Pokemon/Raichu,new/obj/Cards/BaseSet/Pokemon/Venusaur,new/obj/Cards/BaseSet/Pokemon/Zapdos,new/obj/Cards/BaseSet/Pokemon/Beedrill,new/obj/Cards/BaseSet/Pokemon/Dragonair,new/obj/Cards/BaseSet/Pokemon/Dugtrio,new/obj/Cards/BaseSet/Pokemon/Electabuzz,new/obj/Cards/BaseSet/Pokemon/Electrode,new/obj/Cards/BaseSet/Pokemon/Pidgeotto,new/obj/Cards/BaseSet/Pokemon/Arcanine,new/obj/Cards/BaseSet/Pokemon/Charmeleon,new/obj/Cards/BaseSet/Pokemon/Dewgong,new/obj/Cards/BaseSet/Pokemon/Dratini,new/obj/Cards/BaseSet/Pokemon/Farfetchd,new/obj/Cards/BaseSet/Pokemon/Growlithe,new/obj/Cards/BaseSet/Pokemon/Haunter,new/obj/Cards/BaseSet/Pokemon/Ivysaur,new/obj/Cards/BaseSet/Pokemon/Jynx,new/obj/Cards/BaseSet/Pokemon/Kadabra,new/obj/Cards/BaseSet/Pokemon/Kakuna,new/obj/Cards/BaseSet/Pokemon/Machoke,new/obj/Cards/BaseSet/Pokemon/Magikarp,new/obj/Cards/BaseSet/Pokemon/Magmar,new/obj/Cards/BaseSet/Pokemon/Nidorino,new/obj/Cards/BaseSet/Pokemon/Poliwhirl,new/obj/Cards/BaseSet/Pokemon/Porygon,new/obj/Cards/BaseSet/Pokemon/Raticate,new/obj/Cards/BaseSet/Pokemon/Seel,new/obj/Cards/BaseSet/Pokemon/Wartortle,new/obj/Cards/BaseSet/Pokemon/Abra,new/obj/Cards/BaseSet/Pokemon/Bulbasaur,new/obj/Cards/BaseSet/Pokemon/Caterpie,new/obj/Cards/BaseSet/Pokemon/Charmander,new/obj/Cards/BaseSet/Pokemon/Diglett,new/obj/Cards/BaseSet/Pokemon/Doduo,new/obj/Cards/BaseSet/Pokemon/Drowzee,new/obj/Cards/BaseSet/Pokemon/Gastly,new/obj/Cards/BaseSet/Pokemon/Koffing,new/obj/Cards/BaseSet/Pokemon/Machop,new/obj/Cards/BaseSet/Pokemon/Magnemite,new/obj/Cards/BaseSet/Pokemon/Metapod,new/obj/Cards/BaseSet/Pokemon/NidoranM,new/obj/Cards/BaseSet/Pokemon/Onix,new/obj/Cards/BaseSet/Pokemon/Pidgey,new/obj/Cards/BaseSet/Pokemon/Pikachu,new/obj/Cards/BaseSet/Pokemon/Poliwag,new/obj/Cards/BaseSet/Pokemon/Ponyta,new/obj/Cards/BaseSet/Pokemon/Rattata,new/obj/Cards/BaseSet/Pokemon/Sandshrew,new/obj/Cards/BaseSet/Pokemon/Squirtle,new/obj/Cards/BaseSet/Pokemon/Starmie,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Tangela,new/obj/Cards/BaseSet/Pokemon/Voltorb,new/obj/Cards/BaseSet/Pokemon/Vulpix,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Clefairy_Doll,new/obj/Cards/BaseSet/Trainer/Computer_Search,new/obj/Cards/BaseSet/Trainer/Devolution_Spray,new/obj/Cards/BaseSet/Trainer/Impostor_Professor_Oak,new/obj/Cards/BaseSet/Trainer/Item_Finder,new/obj/Cards/BaseSet/Trainer/Lass,new/obj/Cards/BaseSet/Trainer/Pokemon_Breeder,new/obj/Cards/BaseSet/Trainer/Pokemon_Trader,new/obj/Cards/BaseSet/Trainer/Scoop_Up,new/obj/Cards/BaseSet/Trainer/Super_Energy_Removal,new/obj/Cards/BaseSet/Trainer/Defender,new/obj/Cards/BaseSet/Trainer/Energy_Retrieval,new/obj/Cards/BaseSet/Trainer/Full_Heal,new/obj/Cards/BaseSet/Trainer/Maintenance,new/obj/Cards/BaseSet/Trainer/PlusPower,new/obj/Cards/BaseSet/Trainer/Pokemon_Center,new/obj/Cards/BaseSet/Trainer/Pokemon_Flute,new/obj/Cards/BaseSet/Trainer/Pokedex,new/obj/Cards/BaseSet/Trainer/Professor_Oak,new/obj/Cards/BaseSet/Trainer/Revive,new/obj/Cards/BaseSet/Trainer/Super_Potion,new/obj/Cards/BaseSet/Trainer/Bill,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Energy/Double_Colorless_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy)
			verb
				Open()
					var/HoloChance=rand(1,3)
					var/ChosenCards=list()
					if(HoloChance==1)
						var/CardList=list()
						for(var/obj/Cards/BaseSet/C1 in Cards)
							if(C1.Rarity=="H")
								CardList+=C1
						ChosenCards+=pick(CardList)
					else
						var/CardList=list()
						for(var/obj/Cards/BaseSet/C1 in Cards)
							if(C1.Rarity=="R")
								CardList+=C1
						ChosenCards+=pick(CardList)
					var/UCardList=list()
					for(var/obj/Cards/BaseSet/C2 in Cards)
						if(C2.Rarity=="U")
							UCardList+=C2
					var/CCardList=list()
					for(var/obj/Cards/BaseSet/C3 in Cards)
						if(C3.Rarity=="C")
							CCardList+=C3
					ChosenCards+=pick(UCardList)
					ChosenCards+=pick(UCardList)
					ChosenCards+=pick(UCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					ChosenCards+=pick(CCardList)
					for(var/obj/Cards/BaseSet/NC in ChosenCards)
						var/obj/Cards/NCC = new NC.type
						usr<<"You got a [NCC]{[NCC.Rarity]}!"
						NCC.InTrunk=1
						usr.contents+=NCC
						usr.Trunk+=NCC
					usr.Save()
					usr.Inventory-=src
					del(src)
		DblClick()
			if(usr.InShop)
				switch(input("Would you like to buy [src] for [Price]?")in list("Yes","No"))
					if("Yes")
						if(usr.Money>=Price)
							usr.Money-=Price
							var/obj/Packs/NP = new src.type
							usr.contents+=NP
							usr.Inventory+=NP
					if("No")
						return

obj
	ThemeDecks
		icon='ThemeDecks.dmi'
		Price=1500
		var
			Cards=list()
		Blackout
			icon_state="Blackout"
			Cards=list(new/obj/Cards/BaseSet/Pokemon/Hitmonchan,new/obj/Cards/BaseSet/Trainer/Super_Energy_Removal,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/PlusPower,new/obj/Cards/BaseSet/Trainer/Pokedex,new/obj/Cards/BaseSet/Pokemon/Machoke,new/obj/Cards/BaseSet/Pokemon/Machoke,new/obj/Cards/BaseSet/Pokemon/Wartortle,new/obj/Cards/BaseSet/Pokemon/Wartortle,new/obj/Cards/BaseSet/Pokemon/Farfetchd,new/obj/Cards/BaseSet/Pokemon/Farfetchd,new/obj/Cards/BaseSet/Pokemon/Sandshrew,new/obj/Cards/BaseSet/Pokemon/Sandshrew,new/obj/Cards/BaseSet/Pokemon/Sandshrew,new/obj/Cards/BaseSet/Pokemon/Onix,new/obj/Cards/BaseSet/Pokemon/Onix,new/obj/Cards/BaseSet/Pokemon/Onix,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Machop,new/obj/Cards/BaseSet/Pokemon/Machop,new/obj/Cards/BaseSet/Pokemon/Machop,new/obj/Cards/BaseSet/Pokemon/Machop,new/obj/Cards/BaseSet/Pokemon/Squirtle,new/obj/Cards/BaseSet/Pokemon/Squirtle,new/obj/Cards/BaseSet/Pokemon/Squirtle,new/obj/Cards/BaseSet/Pokemon/Squirtle,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fighting_Basic_Energy)
		Brushfire
			icon_state="Brushfire"
			Cards=list(new/obj/Cards/BaseSet/Pokemon/Arcanine,new/obj/Cards/BaseSet/Pokemon/Ninetales,new/obj/Cards/BaseSet/Trainer/PlusPower,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Trainer/Energy_Removal,new/obj/Cards/BaseSet/Trainer/Lass,new/obj/Cards/BaseSet/Pokemon/Charmeleon,new/obj/Cards/BaseSet/Pokemon/Charmeleon,new/obj/Cards/BaseSet/Pokemon/Growlithe,new/obj/Cards/BaseSet/Pokemon/Growlithe,new/obj/Cards/BaseSet/Pokemon/Vulpix,new/obj/Cards/BaseSet/Pokemon/Vulpix,new/obj/Cards/BaseSet/Pokemon/Tangela,new/obj/Cards/BaseSet/Pokemon/Tangela,new/obj/Cards/BaseSet/Trainer/Energy_Retrieval,new/obj/Cards/BaseSet/Trainer/Energy_Retrieval,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Pokemon/Charmander,new/obj/Cards/BaseSet/Pokemon/Charmander,new/obj/Cards/BaseSet/Pokemon/Charmander,new/obj/Cards/BaseSet/Pokemon/Charmander,new/obj/Cards/BaseSet/Pokemon/NidoranM,new/obj/Cards/BaseSet/Pokemon/NidoranM,new/obj/Cards/BaseSet/Pokemon/NidoranM,new/obj/Cards/BaseSet/Pokemon/NidoranM,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy,new/obj/Cards/BaseSet/Energy/Fire_Basic_Energy)
		Overgrowth
			icon_state="Overgrowth"
			Cards=list(new/obj/Cards/BaseSet/Pokemon/Beedrill,new/obj/Cards/BaseSet/Pokemon/Gyarados,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Pokemon/Kakuna,new/obj/Cards/BaseSet/Pokemon/Kakuna,new/obj/Cards/BaseSet/Pokemon/Ivysaur,new/obj/Cards/BaseSet/Pokemon/Ivysaur,new/obj/Cards/BaseSet/Pokemon/Magikarp,new/obj/Cards/BaseSet/Pokemon/Magikarp,new/obj/Cards/BaseSet/Trainer/Super_Potion,new/obj/Cards/BaseSet/Trainer/Super_Potion,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Bill,new/obj/Cards/BaseSet/Trainer/Bill,new/obj/Cards/BaseSet/Pokemon/Starmie,new/obj/Cards/BaseSet/Pokemon/Starmie,new/obj/Cards/BaseSet/Pokemon/Starmie,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Weedle,new/obj/Cards/BaseSet/Pokemon/Bulbasaur,new/obj/Cards/BaseSet/Pokemon/Bulbasaur,new/obj/Cards/BaseSet/Pokemon/Bulbasaur,new/obj/Cards/BaseSet/Pokemon/Bulbasaur,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Pokemon/Staryu,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Water_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy,new/obj/Cards/BaseSet/Energy/Grass_Basic_Energy)
		Zap
			icon_state="Zap"
			Cards=list(new/obj/Cards/BaseSet/Pokemon/Kadabra,new/obj/Cards/BaseSet/Pokemon/Mewtwo,new/obj/Cards/BaseSet/Trainer/Super_Potion,new/obj/Cards/BaseSet/Trainer/Potion,new/obj/Cards/BaseSet/Trainer/Defender,new/obj/Cards/BaseSet/Trainer/Pokedex,new/obj/Cards/BaseSet/Trainer/Computer_Search,new/obj/Cards/BaseSet/Pokemon/Haunter,new/obj/Cards/BaseSet/Pokemon/Haunter,new/obj/Cards/BaseSet/Pokemon/Jynx,new/obj/Cards/BaseSet/Pokemon/Jynx,new/obj/Cards/BaseSet/Pokemon/Drowzee,new/obj/Cards/BaseSet/Pokemon/Drowzee,new/obj/Cards/BaseSet/Trainer/Bill,new/obj/Cards/BaseSet/Trainer/Bill,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Gust_of_Wind,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Trainer/Switch,new/obj/Cards/BaseSet/Pokemon/Abra,new/obj/Cards/BaseSet/Pokemon/Abra,new/obj/Cards/BaseSet/Pokemon/Abra,new/obj/Cards/BaseSet/Pokemon/Gastly,new/obj/Cards/BaseSet/Pokemon/Gastly,new/obj/Cards/BaseSet/Pokemon/Gastly,new/obj/Cards/BaseSet/Pokemon/Magnemite,new/obj/Cards/BaseSet/Pokemon/Magnemite,new/obj/Cards/BaseSet/Pokemon/Magnemite,new/obj/Cards/BaseSet/Pokemon/Pikachu,new/obj/Cards/BaseSet/Pokemon/Pikachu,new/obj/Cards/BaseSet/Pokemon/Pikachu,new/obj/Cards/BaseSet/Pokemon/Pikachu,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Lightning_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy,new/obj/Cards/BaseSet/Energy/Psychic_Basic_Energy)
		verb
			Open()
				var/obj/Deck/D=new/obj/Deck
				usr.Decks+=D
				usr.contents+=D
				D.name="[src.name]"
				usr<<"Your new deck will be called {[D.name]}!"
				usr.CurrentDeck=D
				for(var/obj/Cards/C in Cards)
					var/obj/Cards/NCC = new C.type
					NCC.InDeck=1
					usr.contents+=NCC
					D.DeckList+=NCC
				winset(usr,"Collection","is-visible=true")
				usr.Inventory-=src
				usr.UpdateTrunk()
				usr.UpdateDeckBuilder()
				del(src)