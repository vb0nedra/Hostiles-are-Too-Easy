## if already initialized
execute if entity @s[tag=vbonedra.hate-zombie] run return 0


## variant
# revenant
execute \
    if function vbonedra.hate:util/deep_underground \
    if predicate {condition:random_chance,chance:0.1} \
        run return run function vbonedra.hate:initialize/variant/zombie/revenant
# pumpkinhead
execute if predicate {condition:random_chance,chance:0.05} run return run function vbonedra.hate:initialize/variant/zombie/pumpkinhead
# brutal_ex
execute if score world_progression vbonedra.const >= hardmode vbonedra.const \
    if predicate {condition:random_chance,chance:0.05} run return run function vbonedra.hate:initialize/variant/zombie/brutal_ex
# gargantua
execute if entity @s[type=!zombie_villager] \
    if score world_progression vbonedra.const >= post_wither vbonedra.const \
    if predicate {condition:random_chance,chance:0.01} run return run function vbonedra.hate:initialize/variant/zombie/gargantua
# normal
return run function vbonedra.hate:initialize/variant/zombie/normal

