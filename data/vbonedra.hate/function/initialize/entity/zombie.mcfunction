## tag
tag @s add vbonedra.hate-zombie


## ability
tag @s add vbonedra.hate-ability-leap-attack
tag @s add vbonedra.hate-ability-hunt-zombie
tag @s add vbonedra.hate-ability-scent-low_health
tag @s add vbonedra.hate-ability-extinguish_light_source
tag @s add vbonedra.hate-ability-trample

# tag @s add vbonedra.hate-ability-call_of_the_horde
# tag @s add vbonedra.hate-ability-entity_conversion-skeleton-burning_fire
# tag @s add vbonedra.hate-ability-entity_conversion-wither_skeleton-burning_lava
# tag @s add vbonedra.hate-ability-eat-meat
# tag @s add vbonedra.hate-ability-baby_ride
# # when in boat or minecart, breaks it
# tag @s add vbonedra.hate-ability-break_boat_and_minecart
# # when close to bed, replace it with same color wool stairs
# tag @s add vbonedra.hate-ability-mine_bed
# # if on fire and stands in fire, extinguish fire
# tag @s add vbonedra.hate-ability-trample-fire
# # if stands near wall, could climb it up to 3 blocks
# tag @s add vbonedra.hate-ability-wall_climb

# # hard to add ability
# # if 3+ zombies nearby and target is far away, could climb one zombie, then tag itself as 1-climber; if 3+ N-climbers nearby and target is far away, could climb one N-climber, then tag itself as N+1-climber; when theres no need to climb anymore, starts slow_falling
# tag @s add vbonedra.hate-ability-horde_climb
# # could mine loose blocks, when tries to mine creates sound and particles, when mined block drops its loot_table
# tag @s add vbonedra.hate-ability-mine
# # collects and places blocks somehow
# tag @s add vbonedra.hate-ability-build



# execute summon zombie run data merge entity @s {Passengers:[{id:wandering_trader}]}
# execute as @e[type=wandering_trader] at @s run data modify entity @s wander_target set from entity @e[type=pig,sort=nearest,limit=1] Pos
