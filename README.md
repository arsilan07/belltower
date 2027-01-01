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
		
# Screenshots
<img width="1366" height="768" alt="mainGame" src="https://github.com/user-attachments/assets/82a4481f-8f48-4d7e-943d-de38363c0bf4" />
<img width="1366" height="768" alt="lvl1Game" src="https://github.com/user-attachments/assets/6fa0ca4a-82a3-4059-bc7d-bb6c9340a5d7" />
<img width="1366" height="768" alt="lvl5game" src="https://github.com/user-attachments/assets/a42d3096-20a7-4d6f-a4c6-9dacfb1ccad0" />
<img width="1366" height="768" alt="lvl4game" src="https://github.com/user-attachments/assets/cf5c71fb-4333-4ecd-b3df-bc356adf8a33" />
<img width="1366" height="768" alt="lvl2Game" src="https://github.com/user-attachments/assets/17461a6b-a829-4571-bd57-5b78d0d6231c" />
<img width="1366" height="768" alt="lvl6game" src="https://github.com/user-attachments/assets/82b28dcb-84c4-4fb9-a8c8-f4ce281ae92d" />
<img width="1366" height="768" alt="lvl7game" src="https://github.com/user-attachments/assets/1b63657e-60f6-4541-a8eb-61fda0e517c7" />
<img width="1366" height="768" alt="crackedwallcode" src="https://github.com/user-attachments/assets/75cd6361-7595-4fe8-a638-77a2676c06d9" />
<img width="1366" height="768" alt="gamestatecode" src="https://github.com/user-attachments/assets/d8339bef-d05f-448b-a941-8c190e7c5a23" />
<img width="1366" height="768" alt="mainbellcode" src="https://github.com/user-attachments/assets/1cf4a6a1-2868-4bf9-bdf2-f23b413f804e" />
<img width="1366" height="768" alt="playercode" src="https://github.com/user-attachments/assets/62193628-af73-47d0-9a54-9743145c1324" />
<img width="1366" height="768" alt="warden" src="https://github.com/user-attachments/assets/9a4505ae-cc40-4dac-be86-cc659cc1de87" />
<img width="1366" height="768" alt="awning" src="https://github.com/user-attachments/assets/2be23509-3567-4c82-ad36-a78880ed4ece" />
<img width="1366" height="768" alt="archway" src="https://github.com/user-attachments/assets/c532dcaa-9e0f-4ae7-96a4-0279a94b7d6d" />
<img width="1366" height="768" alt="barrel" src="https://github.com/user-attachments/assets/d2ca96a0-97ff-42c6-9e13-869cd9b00b45" />
<img width="1366" height="768" alt="belfry" src="https://github.com/user-attachments/assets/1e5b26a3-48c7-4e3b-ae14-ad9bc46b5b98" />

		
		
		
