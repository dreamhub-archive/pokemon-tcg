mob
	verb
		World_Say(msg as text)
			if(!usr.Muted)
				world<<"{World}[usr] says: [msg]"
			else
				usr<<"You are muted!"
		Say(msg as text)
			if(!usr.Muted)
				view()<<"{View}[usr] says: [msg]"
			else
				usr<<"You are muted!"