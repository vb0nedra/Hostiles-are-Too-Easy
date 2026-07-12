## shared
function vbonedra.hate:initialize/variant/zombie/shared_initialization


## tag
tag @s add vbonedra.hate-zombie-brutal_ex


## ability
tag @s add vbonedra.hate-ability-leap-attack


## equipment
loot replace entity @s armor.head loot vbonedra.hate:equipment/entity/brutal_ex/head
loot replace entity @s armor.chest loot vbonedra.hate:equipment/entity/brutal_ex/chest
item replace entity @s armor.legs with air
item replace entity @s armor.feet with air
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/brutal_ex/mainhand
item replace entity @s weapon.offhand with air

