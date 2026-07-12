## shared
function vbonedra.hate:initialize/variant/zombie/shared_initialization


## tag
tag @s add vbonedra.hate-zombie-pumpkinhead


## ability
tag @s add vbonedra.hate-ability-leap-attack


## equipment
loot replace entity @s armor.head loot vbonedra.hate:equipment/entity/pumpkinhead/head
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/pumpkinhead/mainhand
loot replace entity @s weapon.offhand loot vbonedra.hate:equipment/entity/pumpkinhead/offhand


## attribute
attribute @s movement_speed modifier add vbonedra:hate-movement_speed-zombie-variant-pumpkinhead 0.15 add_multiplied_base
