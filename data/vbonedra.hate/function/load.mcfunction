tellraw @a [{"bold":true,"text":"[Hostiles are Too Easy]"}," Reloaded"]


## scoreboard
# basic, temp used inside chained functions aka meant to be one time use, const used in any functions aka global variables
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
# used in tracking world progression, updated in advancements
scoreboard players set pre_hardmode vbonedra.const 1
scoreboard players set hardmode vbonedra.const 2
scoreboard players set post_wither vbonedra.const 3
scoreboard players set post_dragon vbonedra.const 4
execute unless score world_progression vbonedra.const matches 1.. run scoreboard players set world_progression vbonedra.const 1


## team
# support
team add vbonedra.hate-summoner_and_support
team modify vbonedra.hate-summoner_and_support friendlyFire false


## start main loop
function vbonedra.hate:loop


## TODO: when player enters end, they must get randomly teleported back into the overworld, if world_progression isnt post_wither

### TODO:
## Ability
# witch - ender pearl to target (when target is too far for potions)
# witch - support summon (forever angry wolf or silverfish that dies when origin witch dies)
# zombie - mine
# bogged - sink in mud
# husk - sink in sand
# wolf - attack annoying (when specific entity nearby for too long)
# enderman - attack annoying
# spider - attack annoying
# ziglin - attack annoying without golden armor (attack annoying, but theres a chance to not attack based on amount of golden armor)
# #slime - split on damage (each slime could split a few times when their damage goes down, splitted slimes are 1 size smaller and cant split)
# #slime - small slime deals 1 damage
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



## TODO: dragon fight
# dragon has Y movement fix, or just wait another ~5 years for mojang to maybe fix it
# each crystal summons marker that would be used later on (10 crystals)
# destroying any crystal applies darkness for 15 seconds to all players in end
# dragon fireball has slug shot ability, but without inner circle
# dragon removes all water and lava on its path, so its impossible to stall it
# dragon has totem of undying in case player deals massive damage somehow, when it used, dragon gets hp set to max hp of next phase
#
# dragon gets tags for each phase
# each phase change calls dragon tags update, if dragon still has tags from prevoiuse phase, respective logic gets called
# each phase change has respecting roar sound
# each phase change has respecting particle
# each phase change has respecting dragon name
# each phase change updates dragon max_health
# when dragon 256+ blocks from 0 0, it gets spread from 0 0 with distance 64
#
# phase 1 - vanilla fight / crystal fight
# starts when dragon initializes
# ender dragon has x3 Health (200 -> 600)
#
# phase 2 - new crystal fight
# starts when dragon loses 100/600 health
# all existing crystals build iron bars cages that have no holes to shot through
# dragon picks 3 random markers, they build iron bars cages that have no holes to shot through
# dragon picks 1 random marker, it summons immovable ghass with holes for ghasts to shoot, after it gets broken, dragon picks next random marker and cycle repeats like that untill 3 such crystals was broken
# each 50 hp dragon loses, shulker summoned
#
# phase 3 - phantom fight
# starts when dragon loses 100/500 health
# all players get teleported in overworld to random X and Z pos from -1280 to 1280
# when players come back to the end, if any crystal still exists, all players get struck by lightning and get darkness for 15 seconds and all existing crystals blow up and summon new crystals riding ghasts
# each 50 hp dragon loses, summon power sets to 16, then random amount of phantoms summoned with random 1..4 scale, each summon takes 1/4 of cubed scale from power
#
# phase 4 - twin fight
# starts when dragon loses 100/400 health
# fake dragon summoned, it has 100 health, player that attacks it gets struck by lightning
# twin could perform random ability of phase 1..3
# when dragon loses 100 health, twin dies, each enderman gets replaced by random mob: zombie, skeleton, creeper, spider
#
# phase 5 - final fight
# starts when dragon loses 100/300 health
# just dragon and player
# area clouds that apply wither effect for 5 seconds and last 30 seconds randomply summoned
# dragon fireball summons powdered snow falling block

# other dragon fight ideas
# phase 1 - vanilla fight / crystal fight
# corrupted fountain: central exit portal spews lingering purple breath, forcing players to fight from the outer edges
# crystal link: crystals beam energy directly into the dragon; attacking the dragon while linked transfers 100% damage back to attackers
# resonant pillars: towers vibrate at high frequencies, dealing continuous damage and knocking back players who try to climb them
# meteor strike: dragon shoots giant fireballs into the sky that rain down as exploding magma blocks across the main island
# phase 2 - new crystal fight
# alchemist blaze: summoned blazes shoot lingering potion fireballs that apply wither 2 and slowness to the area
# magma roots: obsidian pillars bleed magma blocks downward, slowly covering the ground around them with burning fire hazards
# heavy air: double local gravity
# phase 3 - phantom fight
# gravity inversion: dragon roars and gives all players levitation for 5 seconds
# phantom net: phantoms leave a trail of slow-falling cobwebs in the air, trapping players who fly around carelessly
# sky pollution: phantoms release blindness area clods on death on the ground, those give 15 second effects and last 60 seconds
# abyss pull: on attack phantom might pickup player
# phase 4 - twin fight
# identity thief: twin temporarily copies the nametag and skin of a random player, tricking teammates into attacking each other
# hallucination loop: getting hit by the twin forces the player to fight a localized illusionary duplicate of themselves for 10 seconds
