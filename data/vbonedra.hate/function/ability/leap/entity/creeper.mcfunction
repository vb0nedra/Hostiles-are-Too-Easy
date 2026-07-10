## condition
execute store result score condition vbonedra.temp run function vbonedra.hate:ability/leap/condition
execute if score condition vbonedra.temp matches 0 run scoreboard players operation @s vbonedra.creeper-fuse -= loop_schedule_ticks vbonedra.const
execute if score @s vbonedra.creeper-fuse matches ..0 run scoreboard players set @s vbonedra.creeper-fuse 0
execute if score condition vbonedra.temp matches 0 run return 0

## check
# store  fuse
execute store result score fuse vbonedra.temp run data get entity @s Fuse
scoreboard players remove fuse vbonedra.temp 10
execute if score fuse vbonedra.temp matches ..0 run execute store result score fuse vbonedra.temp run data get entity @s Fuse 0.5
# count estimated fuse
execute if function vbonedra.hate:util/three_blocks_near_target run scoreboard players operation @s vbonedra.creeper-fuse += loop_schedule_ticks vbonedra.const
# check if its time to leap
execute unless score @s vbonedra.creeper-fuse >= fuse vbonedra.temp run return 0

## leap
function vbonedra.hate:ability/leap/leap
# reset estimated fuse
scoreboard players set @s vbonedra.creeper-fuse 0
