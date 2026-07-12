## condition
# has target
execute unless function vbonedra.hate:util/has_target run return 0
# target nearby
execute at @s on target unless entity @s[distance=..8] run return 0
# has no other supports
execute at @s as @e[tag=vbonedra.hate-skeleton-variant-longdead,distance=..6] run return 0


## summon
# team
team join vbonedra.hate-summoner_and_support
# remove tag
tag @s remove vbonedra.hate-ability-support_summon-bone_lord
# skeleton
execute at @s positioned ~-1 ~ ~-1 rotated as @s summon skeleton run function vbonedra.hate:ability/support_summon/support/longdead
execute at @s positioned ~1 ~ ~-1 rotated as @s summon skeleton run function vbonedra.hate:ability/support_summon/support/longdead
execute at @s positioned ~-1 ~ ~1 rotated as @s summon skeleton run function vbonedra.hate:ability/support_summon/support/longdead
execute at @s positioned ~1 ~ ~1 rotated as @s summon skeleton run function vbonedra.hate:ability/support_summon/support/longdead
