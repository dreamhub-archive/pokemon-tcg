mob
	var
		cansave=0
		list
			V=list()
mob/Write(var/savefile/F)
	..()
	F["x"] << x
	F["y"] << y
	F["z"] << z
mob/Read(var/savefile/F)
	..()
	var/turf/T = locate(F["x"], F["y"], F["z"])
	if(T)
		loc = T
client/proc
	Save()
		if(src.mob.cansave)
			var/savefile/F = new("/players/[src.key]")
			src.mob.V = src.mob.verbs
			F["mob"] << src.mob
			F["x"] << src.mob.x
			F["y"] << src.mob.y
			F["z"] << src.mob.z
			src<<"<b>You saved your game..."
	Load()
		var/savefile/F = new("/players/[src.key]")
		if(F)
			src<<"<b>Loading please wait..."
			var/mob/newmob = new()
			if(!newmob)
				F["mob"] >> newmob
				if(!newmob.FileSave)
					src<<"<b>Error! You have no savefile, moving to creation..."
					src.mob.Creation()
					return
			else
				var/turf/T = locate(F["x"], F["y"], F["z"])
				if(T)
					newmob.loc = T
				for(var/stuff in newmob.V)
					newmob.verbs += stuff
				newmob.client = src.mob
				src<<"<b>File loaded!"
				world<<"<font color=yellow>[src.mob.name] has joined us!"
				src.mob.cansave=1
mob
	verb
		Save()
			client.Save()
mob
	proc
		Creation()
			var/n=input(src,"What is your name?","Name")as text
			if(!n)
				src.name="[src.key]"
			else
				src.name="[n]"
			switch(input(src,"Please select a starter deck from the list...","Starter Deck")in list("Blackout","Brushfire","Overgrowth","Zap"))
				if("Blackout")
					var/obj/ThemeDecks/A=new/obj/ThemeDecks/Blackout
					src.contents+=A
					src.Inventory+=A
				if("Brushfire")
					var/obj/ThemeDecks/A=new/obj/ThemeDecks/Brushfire
					src.contents+=A
					src.Inventory+=A
				if("Overgrowth")
					var/obj/ThemeDecks/A=new/obj/ThemeDecks/Overgrowth
					src.contents+=A
					src.Inventory+=A
				if("Zap")
					var/obj/ThemeDecks/A=new/obj/ThemeDecks/Zap
					src.contents+=A
					src.Inventory+=A
			if(src.gender=="male")
				src.icon='Avatars.dmi'
				src.icon_state="1"
			if(src.gender=="female")
				src.icon='Avatars.dmi'
				src.icon_state="2"
			src.loc=locate(7,8,1)
			src.cansave=1
			src.FileSave=1