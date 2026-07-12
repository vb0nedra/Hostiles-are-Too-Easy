## tag
tag @s add vbonedra.hate-arrow


## check if skeleton arrow and skeleton has limited_spawn_arrows tag
execute on origin if entity @s[type=#vbonedra.hate:entity/skeleton,tag=vbonedra.hate-ability-limited_spawn_arrows] run function vbonedra.hate:ability/limited_spawn_arrows/limited_spawn_arrows


## skeleton fire arrow TODO: add check for infernal skeleton
execute on origin unless entity @s[type=#vbonedra.hate:entity/skeleton] run return 0
# random
execute if score world_progression vbonedra.const < hardmode vbonedra.const if predicate {condition:random_chance,chance:0.02} run data modify entity @s Fire set value 1200
execute if score world_progression vbonedra.const >= hardmode vbonedra.const if predicate {condition:random_chance,chance:0.2} run data modify entity @s Fire set value 1200
# on fire
execute if function vbonedra.hate:util/origin_on_fire run data modify entity @s Fire set value 1200