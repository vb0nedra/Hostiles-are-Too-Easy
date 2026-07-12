## if already initialized
execute if entity @s[tag=vbonedra.hate-skeleton] run return 0


## variant
# withered
execute \
    unless entity @s[type=wither_skeleton] \
    if score world_progression vbonedra.const >= post_wither vbonedra.const \
    if predicate {condition:random_chance,chance:0.25} \
        run return run function vbonedra.hate:initialize/variant/skeleton/reinitialize/withered
# longdead
execute \
    if function vbonedra.hate:util/deep_underground \
    if predicate {condition:random_chance,chance:0.25} \
        run return run function vbonedra.hate:initialize/variant/skeleton/longdead
# bone_lord
execute \
    if function vbonedra.hate:util/deep_underground \
    if score world_progression vbonedra.const >= hardmode vbonedra.const \
    if predicate {condition:random_chance,chance:0.1} \
        run return run function vbonedra.hate:initialize/variant/skeleton/bone_lord
# normal
return run function vbonedra.hate:initialize/variant/skeleton/normal

