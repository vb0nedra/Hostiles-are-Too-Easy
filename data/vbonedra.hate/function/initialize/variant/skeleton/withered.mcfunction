## shared
function vbonedra.hate:initialize/variant/skeleton/shared_initialization

## tag
tag @s add vbonedra.hate-skeleton-variant-withered
tag @s add vbonedra.hate-skeleton


## scale
attribute @s scale base set 0.8


## reinitialize
function vbonedra.hate:initialize/entity/skeleton


## equipment
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/skeleton/mainhand
