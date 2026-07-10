## reset tags
tag @s remove vbonedra.hate-temp-low_health
tag @s remove vbonedra.hate-temp-ender_pearl

## update tags
# low_health
execute store result score max_health vbonedra.temp run attribute @s max_health get 0.5
execute store result score health vbonedra.temp run data get entity @s Health
execute if score health vbonedra.temp <= max_health vbonedra.temp run tag @s add vbonedra.hate-temp-low_health
# ender_pearl
execute store result score ender_pearl vbonedra.temp run clear @s #vbonedra.hate:ender_item 0
execute if score ender_pearl vbonedra.temp matches 1.. unless items entity @s armor.head #map_invisibility_equipment run tag @s add vbonedra.hate-temp-ender_pearl

