# BELLTOWER

Belltower is a 3D first-person stealth-adventure game built in Godot 4.8 (Forward+ and Jolt Physics). You climb through seven alpine monastery courtyards, kitchens, archives, and bridges carrying a brass hand-bell with three switchable modes (Strike, Mute, and Toll) to deal with patrolling Wardens, locked gates, and swinging pendulum hammers before ringing each level's Main Bell.

Play / Demo Link: https://zuhaibmir.itch.io/belltower

# Gameplay

I built Belltower as a level-based 3D stealth game where every stage gives you a clear path to the bell using three bell modes instead of weapons:
	- [1] Strike: Breaks cracked mortar walls and knocks back nearby Wardens.
	- [2] Mute: Quiets your footsteps and slows Wardens and pendulum hammers for a few seconds.
	- [3] Toll: Rings nearby hanging chimes to pull Wardens away from stairs and gates.
	
	# Controls
	- W, A, S, D: Move
	- Mouse: Look around
	- Shift: Sprint
	- Space: Jump
	- E: Interact (read lecterns, unlock gates, ring Main Bell)
	- Left Click: Ring Hand Bell (uses active mode)
	- 1 / 2 / 3: Switch mode (Strike / Mute / Toll)
	- Esc: Pause menu
	
	# Levels
	1. Outer Gatehouse (level_01.tscn) - Shatter the cracked mortar wall and ring the terrace bell.
	2. Cloister Walk (level_02.tscn) - Grab the Bronze Gate Key, sneak past or lure the Warden, and unlock the loft.
	3. Stone Kitchen (level_03.tscn) - Navigate the candlelit hearth and iron island past the Warden.
	4. Archive Loft (level_04.tscn) - Search the two-story cedar library for the key and reach the mezzanine bell.
	5. Foundry Yard (level_05.tscn) - Time your way past two swinging pendulum hammers to the forge terrace.
	6. Chime Bridge (level_06.tscn) - Cross the narrow viaduct and use the watch-pier chime to distract the bridgehead Warden.
	7. Summit Belfry (level_07.tscn) - Use all three modes past the final hammer and Warden to ring the Great Bell at the summit.
	
	# Tech Stack
	- Engine: Godot 4.8 (Forward+ / Jolt Physics)
	- Language: GDScript
	- Time Tracking: Hackatime (godot_super-wakatime)
	
	# How to Run Locally
	1. Install Godot 4.8 .
	2. Clone the repository:
		git clone https://github.com/arsilan07/belltower.git
		cd belltower
		3. Open Godot 4.8, click Import, and select project.godot.
		4. Press F5 to launch from scenes/main_menu.tscn (or F6 on any level in scenes/levels/).
		
	# Problems I Had to Fix
	- Floor and Platform Alignment: In several levels, the floor mesh got shifted or tilted away from its collision shape, causing the player to sink into or stand on invisible floors until the transforms were reset.
	- Direct Level Testing Redirects: Testing later levels directly with F6 restarted back to Level 1 until GameState synced current_level_index from the active scene path.
	- Level 3 Spawn Distance: The Warden originally spawned too close to the player in Level 3 and caught them on frame 1 until the spawn was moved to the entrance.
		
	Screenshots
		
		
		
