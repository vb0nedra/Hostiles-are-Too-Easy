## condition
execute unless function vbonedra.hate:ability/leap/condition run return 0
# weapon
execute if items entity @s weapon.mainhand #vbonedra.hate:weapon/melee run return 0

## leap
function vbonedra.hate:ability/leap/leap

## remove leap tag, since zombie could leap only once
tag @s remove vbonedra.hate-ability-leap-attack
