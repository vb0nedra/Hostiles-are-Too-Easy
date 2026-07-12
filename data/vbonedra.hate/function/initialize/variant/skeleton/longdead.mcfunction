## shared
function vbonedra.hate:initialize/variant/skeleton/shared_initialization

## tag
tag @s add vbonedra.hate-skeleton-variant-longdead


## ability
tag @s add vbonedra.hate-ability-limited_spawn_arrows
tag @s add vbonedra.hate-ability-extinguish_light_source


## score
execute store result score @s vbonedra.skeleton-arrow-count run random value 7..9


## health
attribute @s max_health base set 12.0


## equipment
loot replace entity @s armor.head loot vbonedra.hate:equipment/entity/longdead/head
loot replace entity @s armor.chest loot vbonedra.hate:equipment/entity/longdead/chest
loot replace entity @s armor.legs loot vbonedra.hate:equipment/entity/longdead/legs
loot replace entity @s armor.feet loot vbonedra.hate:equipment/entity/longdead/feet
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/longdead/mainhand
