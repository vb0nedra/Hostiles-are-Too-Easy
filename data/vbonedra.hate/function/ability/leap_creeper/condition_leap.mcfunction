## condition
# if has target nearby
execute at @s on target if entity @s[distance=..7] run return 1
# has no target or target too far
return 0
