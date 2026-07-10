## condition
# if has attacker
execute unless function vbonedra.hate:util/has_attacker run return 0
# randomness
execute if function vbonedra.hate:util/random_per_loop run return 0

## spread panic
# tag attacker
execute on attacker at @s run tag @s add vbonedra.hate-herd_panic-attacker
# spread panic
execute as @e[tag=vbonedra.hate-ability-herd_panic,distance=..8] at @s \
    unless function vbonedra.hate:util/has_attacker \
    if function vbonedra.hate:util/random_per_quarter_loop \
        run damage @s 0 magic by @n[tag=vbonedra.hate-herd_panic-attacker,distance=..16]
# untag attacker
execute as @e[tag=vbonedra.hate-herd_panic-attacker] run tag remove remove vbonedra.hate-herd_panic-attacker
