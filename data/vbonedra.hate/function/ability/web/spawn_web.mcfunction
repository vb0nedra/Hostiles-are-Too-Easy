## calculate motion
# target pos
execute store result score web-x vbonedra.temp run data get storage vbonedra.hate:temp web.Pos[0] 1000
execute store result score web-y vbonedra.temp run data get storage vbonedra.hate:temp web.Pos[1] 1000
execute store result score web-z vbonedra.temp run data get storage vbonedra.hate:temp web.Pos[2] 1000
# self pos
execute store result score self-x vbonedra.temp run data get entity @s Pos[0] 1000
execute store result score self-y vbonedra.temp run data get entity @s Pos[1] 1000
execute store result score self-z vbonedra.temp run data get entity @s Pos[2] 1000
# target pos - self pos = estimated web motion
scoreboard players operation web-x vbonedra.temp -= self-x vbonedra.temp
scoreboard players operation web-y vbonedra.temp -= self-y vbonedra.temp
scoreboard players operation web-z vbonedra.temp -= self-z vbonedra.temp
# cap y motion
execute if score web-y vbonedra.temp matches ..1250 run scoreboard players set web-y vbonedra.temp 1250

## prepare data for web
# save initial motion to generate data structure
data modify storage vbonedra.hate:temp web.Motion set from entity @s Motion
# save data
execute store result storage vbonedra.hate:temp web.Motion[0] double 0.0001 run scoreboard players get web-x vbonedra.temp
execute store result storage vbonedra.hate:temp web.Motion[1] double 0.0002 run scoreboard players get web-y vbonedra.temp
execute store result storage vbonedra.hate:temp web.Motion[2] double 0.0001 run scoreboard players get web-z vbonedra.temp

## apply web motion
data modify entity @s Motion set from storage vbonedra.hate:temp web.Motion
