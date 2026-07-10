## condition
execute unless function vbonedra.hate:ability/be_afraid/condition run return 0

## add tags
execute as @e[type=#vbonedra.hate:afraid_of/animal_medium,distance=..16] run tag @s add vbonedra.hate-temp-hunter

## target
function vbonedra.hate:ability/be_afraid/panic
