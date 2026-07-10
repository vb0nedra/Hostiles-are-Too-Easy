## condition
# if origin nearby
execute if entity @n[tag=vbonedra.hate-ability-fire_blast,distance=..16] run return 0


## clear
particle soul_fire_flame ~ ~ ~ 0.1 0.1 0.1 0 4
kill @s
