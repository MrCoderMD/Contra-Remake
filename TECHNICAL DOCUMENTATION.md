# Technical Documentation

## Player Movement
1. This game uses node based finite state machine to transition b/w player movements (Idle,Run,Prone,Jump etc).
2. Each state has an enter() function which runs for one frame to transition from one state to another.
3. The **process()** and **process_physics()** in each state runs for each frame and physics tick respectively.

## Frame dependence
1. This game is **time-dependent** rather that **frame-dependent**.
2. The original ran on a cap of 60 FPS, so each action was based on frame elapsed.
3. Due to frame independence, the game can run on any FPS (60,120 or 144) according to device.

## Weapons
The weapons are divided into two parts: The single shot(D,F,S) and full auto (M,L).
The game first checks for the current weapon and decides whether to use single tap or hold control for fire button. 
1. **D:** The default weapon runs as original.
2. **M:** The Machine Gun run on 3 burst
3. **F:** The Flamer gun uses a sprite inside it which rotates around its centre by 60 degrees per frame. It has a large hitbox to do larger area damage.
4. **L:** In the original, the Laser Gun was a mix of single shot and full auto where pressing the fire button once repositioned the current sprite to the gun position and holding would make it a slow fire rate full auto gun due to NES's 64 per screen and 8 per horizontal scanline sprite limit. So I removed that limitation and made it a slightly faster fire rate full auto weapon.
5. **S:** The Spread gun was inconsistent with bullet count due to sprite limit, so this game has no problem with that, making it the most powerful weapon amongst all.

## Level Architechture
The levels are divided into three categories, forming a different Class for each type,
1. **Horizontal Scroller:** Jungle, Snow Field, Energy Zone, Hangar, Alien's Lair.
2. **Vertical Scroller:** Waterfall.
3. **Pseudo3D:** Base 1 & 2.
4. These level classes are extended from a common _**Level**_ class which references to the player in its scripts and does other common things like setting sound volume, pausing game etc.
5. Each level class contains a signal function for weapon capsule spawn and stage finish animation when the boss is defeated.
6. Each level has kill zone which removes all wasted bullets and left behind enemies to save power.

## Pseudo3d level working
 1. The Pseudo3D stages consists of a wall where all cores and turrets are placed followed by the remaining space. Between them the enemies (green & red soldiers spawn.
 2. When the player presses Up in this stage, if the current level is not cleared, he will go into a shocked state.
 3. The wall consists of 3 collision shapes at fix y-positions. Each bullet gets one of these y-positions when spawned and when it collides with these, it checks it's y-position and disappears if it matches.
 4. When a core is destroyed, it emits a signal to the level and the level checks whether the current level is out of cores. If true, the level destroys itself along with its child enemies.
 5. After the level is destroyed, the player can go into another state when pressing Up. The sprite of the space changes according to no. of steps.
 6. When player takes 4 steps, the level instantiates all cores and turrets on their positio0n which is stored in their scripts.
 7. After their final levels, the game loads the boss arena which is a separate scene.
 8. The player has three type of movements for Pseudo3D levels, Non-Pseudo3D Levels and Pseudo3D boss levels, which dictate the shooting of player.

## Enemy Architecture
1. The enemies are divided into two classes according to their physics interaction for Area2D and CharacterBody2D nodes.
2. Both classes have a level reference, their damage function and a common death function which removes their bullet collision layer and adds points when they die.
3. The bosses have a dedicated class extended from the _**AreaEnemy**_ class which contains a common function which takes control from the player and emits the stage finish signal.
4. Garmakilma (Stage 4 boss) and Gordea (Stage 6 Boss) are exception because there are 2 Garmakilmas in stage 4 so standard boss script cannot work on it and Gordea is a CharacterBody2D node.

## Backpack Soldier Spawn
1. The backpack soldiers are set to spawn when the player is moving every 5 seconds.
2. When level starts, a 5-seconds timer is set.
3. The timer starts, when the player moves or jumps, and stops when player doesn't move.
4. When time timer goes off, the scripts scans for a solid tile and spawns one on it.
5. The soldiers only run at stage 1, then start shooting at level 3 and starts cloning on stage 6.
6. When it reaches a dead end, it randomly turns back or jumps from there.

## Green Soldier Spawn
1. Pseudo3D levels spawns Green Soldiers using Normal Distributions making harder version appear less than easier ones.
2. **USB(Usain Bolt):** Two soldiers run in opposite direction shooting bullets (base 1) or rolling mines (base 2)
3. **Walk:** A soldier walks slowly in front of player and starts throwing bombs at him. The soldier emits the bomb function and the level executes the function so it looks like that its the soldier throwing bombs.
4. **Hop:** A solder hops continuously in one direction, shooting the player.
5. **MJ4:** $ soldiers gather at centre of the wall, then disperse while shooting the player.

## Projectiles
1. The bullets thrown by stage 1 boss follow a parabolic path which max distance is ramdom b/w 0-200.
2. The halo thrown by stage 2 boss follows the player direction set when its spawn.
3. The bubbles thrown by stage 4 boss, first follows player direction at start, then follows a parabolic trajectory which centre point is the player.
4. The upside down spiders come down randomly at 50% chance.
5. The weapon capsule follows a sin graph path.
