## true ~1 time per ~20 ticks
execute store result score random vbonedra.temp run random value 1..20
execute if score random vbonedra.temp <= loop_schedule_ticks vbonedra.const run return 0
return 1