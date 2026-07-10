## tag
tag @s add vbonedra.hate-arrow


## check if skeleton arrow and skeleton has limited_spawn_arrows tag
execute on origin if entity @s[type=#vbonedra.hate:entity/skeleton,tag=vbonedra.hate-ability-limited_spawn_arrows] run function vbonedra.hate:ability/limited_spawn_arrows/limited_spawn_arrows


