## check
# if has target ..3 blocks nearby, so could ignite
execute if function vbonedra.hate:ability/leap_creeper/condition run tag @s add vbonedra.hate-ability-leap-explosion-ignited
# return unless has ignited tag
execute unless entity @s[tag=vbonedra.hate-ability-leap-explosion-ignited] run return 0

# if target ..6 blocks nearby, so could leap
execute unless function vbonedra.hate:ability/leap_creeper/condition_leap run tag @s remove vbonedra.hate-ability-leap-explosion-ignited
# return unless has ignited tag, means was in leap distance but ran away
execute unless entity @s[tag=vbonedra.hate-ability-leap-explosion-ignited] run return run scoreboard players set @s vbonedra.creeper-fuse 0

## update scores
# count estimated fuse
scoreboard players operation @s vbonedra.creeper-fuse += loop_schedule_ticks vbonedra.const
# store fuse
execute store result score fuse vbonedra.temp run data get entity @s Fuse
scoreboard players remove fuse vbonedra.temp 10
execute if score fuse vbonedra.temp matches ..0 run execute store result score fuse vbonedra.temp run data get entity @s Fuse 0.5
# check if its time to leap
execute unless score @s vbonedra.creeper-fuse >= fuse vbonedra.temp run return 0

## leap
# leap
function vbonedra.hate:ability/leap/leap
data modify entity @s ignited set value true
# reset
tag @s remove vbonedra.hate-ability-leap-explosion-ignited
scoreboard players set @s vbonedra.creeper-fuse -60
