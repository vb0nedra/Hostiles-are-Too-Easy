## update cooldown
scoreboard players operation @s vbonedra.blaze-fire_blast-cooldown -= loop_schedule_ticks vbonedra.const

## check
# particle
execute if score @s vbonedra.blaze-fire_blast-cooldown matches ..100 run particle soul_fire_flame ~ ~1 ~ 0.2 0.4 0.2 0 8
# if its time to blast
execute if score @s vbonedra.blaze-fire_blast-cooldown matches ..0 unless score @s vbonedra.blaze-fire_blast-count matches 1.. run scoreboard players set @s vbonedra.blaze-fire_blast-count 4
# if should blast
execute unless score @s vbonedra.blaze-fire_blast-count matches 1.. run return 0

## blast
# if has target
execute unless function vbonedra.hate:util/has_target run return 0
# if target nearby
execute on target unless entity @s[distance=..4] run return 0
# blast
execute if score @s vbonedra.blaze-fire_blast-cooldown matches ..0 positioned ~ ~1 ~ run function vbonedra.hate:ability/fire_blast/blast

## reset
# if should reset
execute if score @s vbonedra.blaze-fire_blast-count matches 1.. run return 0
# reset
execute store result score @s vbonedra.blaze-fire_blast-cooldown run random value 200..600
scoreboard players set @s vbonedra.blaze-fire_blast-count 0
