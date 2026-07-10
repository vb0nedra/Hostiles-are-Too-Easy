tellraw @a [{"bold":true,"text":"[Hostiles are Too Easy]"}," Reloaded"]

## scoreboard
# basic
scoreboard objectives add vbonedra.temp dummy
scoreboard objectives add vbonedra.const dummy
# custom
scoreboard objectives add vbonedra.creeper-fuse dummy
scoreboard objectives add vbonedra.spider-web-count dummy
scoreboard objectives add vbonedra.spider-web-cooldown dummy
scoreboard objectives add vbonedra.skeleton-arrow-count dummy
scoreboard objectives add vbonedra.blaze-fire_blast-cooldown dummy
scoreboard objectives add vbonedra.blaze-fire_blast-count dummy

## config
# used in counting ticks and in ticking randomized values
scoreboard players set loop_schedule_ticks vbonedra.const 1

## start main loop
function vbonedra.hate:loop


### TODO:
## Ability
# ghast - fire ray
# witch - wolf summon
# zombie - mine
# bogged - sink in mud
# husk - sink in sand
# wolf - attack player
## Variants
# creeper - stalker creeper; silent; spawns in deep caves comonly
# creeper - infernal creeper; fire explosion; spawns in deep caves rarely, replaces ziglins rarely
# zombie - ghoul; doesnt burn under sun, applies slowness V on attack; spawns in caves comonly
# zombie - revenant; wears iron armor or better, silent; spawns in deep caves rarely
# spider - infernal spider; immune to fire, always burns; spawns in deep caves rarely, replaces ziglins rarely
# spider - phase spider; when damaged, teleports randomly limited amount of times and heals up; spawns in deep caves rarely
# skeleton - longdead; has x2 hp of normal skeleton; spawns in deep caves rarely
# skeleton - bone lord; has x4 hp of normal skeleton, when near target and has no support skeletons around, summons 4 support skeletons, buffs all nearby support skeletons; spawns in deep caves rarely
# witch - wandering witch; could summon wolves that attacks target, could curse player by applying random debuff for a long time which could be clinsed by killing witch or by eating golden apple
# witch - eldrich witch; has x4 hp of normal witch, could cast claws that attack target, could summon bat mount for a few seconds, doesn't take fall damage, extra loot; spawns in witch hut
# wolf - hellhound; black angry wolf, immune to fire, always burns, always angry, attacks player or animal or humanoid, couldn't be tamed; replaces zombie in deep caves rarely, replaces ziglins rarely
# wolf - alpha wolf; has 1.25 scale, wolf big sound, attacks nearby player 2 times faster than normal wolf, could be tamed; replaces adult wolf rarely



## TODO: add world progression scoreboard, when player progresses: starts world = 0, enters nether = 1, kills wither += 1, kills dragon += 1 - it updates. when mobs spawn, they check this value and modify their initialization. such scoreboard might be per player? maybe make it optional, so datapack would be fair on servers, checking for player with highest progression in distance

