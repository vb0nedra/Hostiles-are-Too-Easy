## call logic
execute as @e[type=#vbonedra.hate:affected_entity] at @s run function vbonedra.hate:logic_entity

## update player
execute as @a run function vbonedra.hate:update_player

## loop
schedule function vbonedra.hate:loop 1t


# TODO: there must be a few separated loops with 1 tick shift, it must lower mspt
