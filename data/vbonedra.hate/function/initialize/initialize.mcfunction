## tag as initialized, this tag shouldn't be added anywhere else
tag @s add vbonedra.hate-initialized


## increase follow_range
attribute @s follow_range modifier add vbonedra:hate-follow_range-increased 2 add_multiplied_base


## baby nerf
execute if predicate {condition:entity_properties,entity:this,predicate:{flags:{is_baby:true}}} run function vbonedra.hate:initialize/entity/baby


## entity
# mob
execute if entity @s[type=#vbonedra.hate:animal/tiny] run function vbonedra.hate:initialize/entity/animal_tiny
execute if entity @s[type=#vbonedra.hate:animal/medium] run function vbonedra.hate:initialize/entity/animal_medium
execute if entity @s[type=#vbonedra.hate:animal/large] run function vbonedra.hate:initialize/entity/animal_large
execute if entity @s[type=#vbonedra.hate:entity/zombie] run function vbonedra.hate:initialize/entity/zombie
execute if entity @s[type=#vbonedra.hate:entity/skeleton] run function vbonedra.hate:initialize/entity/skeleton
execute if entity @s[type=#vbonedra.hate:entity/creeper] run function vbonedra.hate:initialize/entity/creeper
execute if entity @s[type=#vbonedra.hate:entity/spider] run function vbonedra.hate:initialize/entity/spider
execute if entity @s[type=enderman] run function vbonedra.hate:initialize/entity/enderman
execute if entity @s[type=blaze] run function vbonedra.hate:initialize/entity/blaze
# misc
execute if entity @s[type=arrow] run function vbonedra.hate:initialize/entity/arrow
execute if entity @s[type=fireball] run function vbonedra.hate:initialize/entity/fireball
execute if entity @s[type=small_fireball] run function vbonedra.hate:initialize/entity/small_fireball


## set Health to max_health
execute store result entity @s Health float 1 run attribute @s max_health get

