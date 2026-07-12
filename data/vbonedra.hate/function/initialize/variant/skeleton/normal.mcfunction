## shared
function vbonedra.hate:initialize/variant/skeleton/shared_initialization


## tag
tag @s add vbonedra.hate-skeleton-variant-normal


## ability
tag @s add vbonedra.hate-ability-limited_spawn_arrows


## score
execute store result score @s vbonedra.skeleton-arrow-count run random value 3..6


## health
attribute @s max_health base set 6.0


## equipment
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/skeleton/mainhand

