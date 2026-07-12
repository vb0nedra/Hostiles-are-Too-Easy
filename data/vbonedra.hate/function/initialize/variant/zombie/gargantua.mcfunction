## shared
function vbonedra.hate:initialize/variant/zombie/shared_initialization


## tag
tag @s add vbonedra.hate-zombie-gargantua


## equipment
item replace entity @s armor.head with air
item replace entity @s armor.chest with air
item replace entity @s armor.legs with air
item replace entity @s armor.feet with air
item replace entity @s weapon.mainhand with air
item replace entity @s weapon.offhand with air



## attribute
attribute @s scale base set 2
attribute @s max_health modifier add vbonedra:hate-max_health-zombie-variant-gargantua 7 add_multiplied_base
attribute @s attack_damage base set 10
attribute @s movement_speed modifier add vbonedra:hate-movement_speed-zombie-variant-gargantua 0.5 add_multiplied_base
attribute @s step_height modifier add vbonedra:hate-step_height-zombie-variant-gargantua 1 add_multiplied_base



