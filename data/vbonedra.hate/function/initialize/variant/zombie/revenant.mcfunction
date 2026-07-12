## shared
function vbonedra.hate:initialize/variant/zombie/shared_initialization


## tag
tag @s add vbonedra.hate-zombie-revenant


## data
data modify entity @s Silent set value true


## attribute
attribute @s max_health modifier add vbonedra:hate-max_health-zombie-variant-revenant 0.5 add_multiplied_base


## equipment
loot replace entity @s armor.head loot vbonedra.hate:equipment/entity/revenant/head
loot replace entity @s armor.chest loot vbonedra.hate:equipment/entity/revenant/chest
loot replace entity @s armor.legs loot vbonedra.hate:equipment/entity/revenant/legs
loot replace entity @s armor.feet loot vbonedra.hate:equipment/entity/revenant/feet
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/revenant/mainhand
loot replace entity @s weapon.offhand loot vbonedra.hate:equipment/entity/revenant/offhand

