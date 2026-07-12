## condition
# if has no vehicle
execute if function vbonedra.hate:util/has_vehicle run return 0
# if has target nearby
execute at @s on target if entity @s[distance=..3] run return 1
# has no target or target too far
return 0

## TODO: raycast eyes to eyes to see if zombie wouldn't leap into a wall and creepers wouldn't leap too early
