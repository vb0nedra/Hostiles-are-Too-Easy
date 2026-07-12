## calculate leap pos
# target pos
execute on target run data modify storage vbonedra.hate:temp leap.Pos set from entity @s Pos
execute store result score leap-x vbonedra.temp run data get storage vbonedra.hate:temp leap.Pos[0] 1000
execute store result score leap-y vbonedra.temp run data get storage vbonedra.hate:temp leap.Pos[1] 1000
execute store result score leap-z vbonedra.temp run data get storage vbonedra.hate:temp leap.Pos[2] 1000
# self pos
execute store result score self-x vbonedra.temp run data get entity @s Pos[0] 1000
execute store result score self-y vbonedra.temp run data get entity @s Pos[1] 1000
execute store result score self-z vbonedra.temp run data get entity @s Pos[2] 1000
# target pos - self pos = estimated leap motion
scoreboard players operation leap-x vbonedra.temp -= self-x vbonedra.temp
scoreboard players operation leap-y vbonedra.temp -= self-y vbonedra.temp
scoreboard players operation leap-z vbonedra.temp -= self-z vbonedra.temp
# cap y motion
execute if score leap-y vbonedra.temp matches ..2100 run scoreboard players set leap-y vbonedra.temp 2100
# scoreboard players add leap-y vbonedra.temp 500

## prepare data for leap
# save initial motion to generate data structure
data modify storage vbonedra.hate:temp leap.Motion set from entity @s Motion
# save data
execute store result storage vbonedra.hate:temp leap.Motion[0] double 0.0002 run scoreboard players get leap-x vbonedra.temp
execute store result storage vbonedra.hate:temp leap.Motion[1] double 0.0002 run scoreboard players get leap-y vbonedra.temp
execute store result storage vbonedra.hate:temp leap.Motion[2] double 0.0002 run scoreboard players get leap-z vbonedra.temp

## apply leap motion
data modify entity @s Motion set from storage vbonedra.hate:temp leap.Motion
