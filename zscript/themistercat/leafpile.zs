class LeafPile : Actor {
	Default { 
	+NOINTERACTION; 
	//$Category themistercat 
	} 
	States { 
		Spawn: LFPL A -1; 
		stop; 
	}
}