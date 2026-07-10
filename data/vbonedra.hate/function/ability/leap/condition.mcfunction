## condition
# if has no vehicle
execute if function vbonedra.hate:util/has_vehicle run return 0
# if has target
execute unless function vbonedra.hate:util/has_target run return 0
# if target nearby
execute at @s on target unless entity @s[distance=..4] run return 0
# if on ground
execute unless function vbonedra.hate:util/on_ground run return 0
# TODO: raycast eyes to eyes to see if zombie wouldn't leap into a wall and creepers wouldn't leap too early


## return true
return 1