## condition
# if has no target
execute if function vbonedra.hate:util/has_target run return 0
# randomness
execute if function vbonedra.hate:util/random_per_loop run return 0

## target prey
data modify entity @s angry_at set from entity @n[type=player,gamemode=!creative,gamemode=!spectator,distance=..32,tag=vbonedra.hate-temp-ender_pearl] UUID
