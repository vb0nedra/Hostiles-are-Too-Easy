execute store result score pos_y vbonedra.temp run data get entity @s Pos[1]
execute if score pos_y vbonedra.temp matches ..0 run return 1
execute if dimension the_nether run return 1
return 0