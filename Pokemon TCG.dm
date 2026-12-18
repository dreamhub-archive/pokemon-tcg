world
	map_format = TILED_ICON_MAP
mob
	var
		CurrentDeck
		GDeck
		Muted=0
		tmp/Evolving
		tmp/Active=0
		tmp/Opponent
		tmp/Table
		Money=1500
		TRank=1
		TRankExp=0
		TRankMaxExp=1
		tmp/Energy
		tmp/GraveOpen=0
		tmp/InBattle=0
		tmp/InShop=0
		tmp/OptionUp=0
		tmp/SQuery=""
		tmp/CanMove=1
		FileSave=0
		list
			Trunk=list()
			Decks=list()
			Inventory=list()
			tmp/Hand=list()
			tmp/Prizes=list()
			tmp/Bench=list()
			tmp/Grave=list()
	Stat()
		statpanel("Information")
		stat(src)
		stat("")
		stat("Money:",Money)
		stat("Trainer Rank:","[TRank]([(TRankExp/TRankMaxExp)*100]%)")
		statpanel("Inventory",Inventory)
client
	New()
		..()
		world<<"<font color=yellow>[src] is at the login screen!"
		switch(input(src,"What would you like to do today?","Welcome...")in list("New Character","Load Character"))
			if("New Character")
				src.mob.Creation()
			if("Load Character")
				src.mob.client.Load()
	Del()
		world<<"<font color=yellow>[mob] has logged out!"
		src.mob.client.Save()
		del src.mob
mob
	Move()
		if(CanMove)
			CanMove=0
			..()
			spawn(1)
				CanMove=1
		else
			return