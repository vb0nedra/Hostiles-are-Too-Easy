## target prey
# check for visible targets
execute as @e[tag=vbonedra.hate-temp-prey] if predicate {condition:entity_properties,entity:this,predicate:{effects:{invisibility:{duration:{min:1}}}}} run tag @s remove vbonedra.hate-temp-prey
# target
damage @s 0 magic by @n[tag=vbonedra.hate-temp-prey]

## remove tags
execute as @e[tag=vbonedra.hate-temp-prey] run tag @s remove vbonedra.hate-temp-prey
