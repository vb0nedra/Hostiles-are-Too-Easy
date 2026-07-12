## tag
tag @s add vbonedra.hate-fireball


# enhanced ExplosionPower
execute if score world_progression vbonedra.const <= hardmode vbonedra.const store result entity @s ExplosionPower byte 1 run random value 1..3
execute if score world_progression vbonedra.const >= post_wither vbonedra.const store result entity @s ExplosionPower byte 1 run random value 2..4


## ghast slug shot ability TODO: rewrite to spawn one of more attacks (small_fireball, wind_charge, wither_skull, shulker_bullet, snowball) and mixed variant
# if moves
execute store result score Motion_0 vbonedra.temp run data get entity @n[type=fireball] Motion[0]
execute store result score Motion_1 vbonedra.temp run data get entity @n[type=fireball] Motion[1]
execute store result score Motion_2 vbonedra.temp run data get entity @n[type=fireball] Motion[2]
scoreboard players operation Motion_0 vbonedra.temp += Motion_1 vbonedra.temp
scoreboard players operation Motion_0 vbonedra.temp += Motion_2 vbonedra.temp
execute if score Motion_0 vbonedra.temp matches 0 run return 0
# chance
execute if predicate {condition:random_chance,chance:0.5} run return 0

# 2
execute at @s rotated as @s positioned ^2 ^0 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^1.414 ^1.414 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^2 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-1.414 ^1.414 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-2 ^0 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-1.414 ^-1.414 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^-2 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^1.414 ^-1.414 ^1 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
# 3
execute at @s rotated as @s positioned ^3 ^0 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^2.121 ^2.121 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^3 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-2.121 ^2.121 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-3 ^0 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-2.121 ^-2.121 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^-3 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^2.121 ^-2.121 ^0 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
# inner circle chance
execute if predicate {condition:random_chance,chance:0.5} run return 0
# 1
execute at @s rotated as @s positioned ^1 ^0 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0.707 ^0.707 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^1 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-0.707 ^0.707 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-1 ^0 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^-0.707 ^-0.707 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0 ^-1 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
execute at @s rotated as @s positioned ^0.707 ^-0.707 ^2 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
# replace fireball
execute at @s rotated as @s positioned ^0 ^0 ^3 summon small_fireball run data modify entity @s Motion set from entity @n[tag=vbonedra.hate-fireball] Motion
kill @s



