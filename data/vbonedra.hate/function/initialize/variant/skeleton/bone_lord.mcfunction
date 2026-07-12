## shared
function vbonedra.hate:initialize/variant/skeleton/shared_initialization

## tag
tag @s add vbonedra.hate-skeleton-variant-bone_lord


## ability TODO: support_summon and swap_weapon
tag @s add vbonedra.hate-ability-swap_weapon
tag @s add vbonedra.hate-ability-support_summon-bone_lord
tag @s add vbonedra.hate-ability-extinguish_light_source


## health
attribute @s max_health base set 24.0


## equipment
loot replace entity @s armor.head loot vbonedra.hate:equipment/entity/bone_lord/head
loot replace entity @s armor.chest loot vbonedra.hate:equipment/entity/bone_lord/chest
loot replace entity @s armor.legs loot vbonedra.hate:equipment/entity/bone_lord/legs
loot replace entity @s armor.feet loot vbonedra.hate:equipment/entity/bone_lord/feet
loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/entity/bone_lord/mainhand
loot replace entity @s weapon.offhand loot vbonedra.hate:equipment/entity/bone_lord/offhand
 