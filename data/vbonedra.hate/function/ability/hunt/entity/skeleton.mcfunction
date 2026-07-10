## condition
execute unless function vbonedra.hate:ability/hunt/condition run return 0

## add tags
execute as @e[type=#vbonedra.hate:hunt/skeleton,distance=..16] run tag @s add vbonedra.hate-temp-prey

## target
function vbonedra.hate:ability/hunt/target
