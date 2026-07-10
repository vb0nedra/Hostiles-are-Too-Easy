## condition
# if has target
execute unless function vbonedra.hate:util/has_target run return 0
# update cooldown
scoreboard players operation @s vbonedra.spider-web-cooldown -= loop_schedule_ticks vbonedra.const
# if isn't on cooldown
execute unless score @s vbonedra.spider-web-cooldown matches ..0 run return 0
# randomness
execute if function vbonedra.hate:util/random_per_loop run return 0


## web target
# prepare target pos
execute on target run data modify storage vbonedra.hate:temp web.Pos set from entity @s Pos
# spawn web
summon falling_block ~ ~ ~ {BlockState:{Name:"minecraft:cobweb"},DropItem:false}
execute as @n[type=falling_block,nbt={BlockState:{Name:"minecraft:cobweb"},DropItem:false}] run function vbonedra.hate:ability/web/spawn_web
# remove 1 web
scoreboard players remove @s vbonedra.spider-web-count 1
# set cooldown
execute store result score @s vbonedra.spider-web-cooldown run random value 80..160

## remove tag if has no web left
execute unless score @s vbonedra.spider-web-count matches 1.. run tag @s remove vbonedra.hate-ability-web