## update scores
scoreboard players set @s vbonedra.blaze-fire_blast-cooldown 5
scoreboard players remove @s vbonedra.blaze-fire_blast-count 1

## blast
# playsound
playsound entity.blaze.shoot hostile @a ~ ~ ~ 1 0.8 0
# blast
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.5d,0d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,0.5d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,0d,0.5d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.5d,0d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,-0.5d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,0d,-0.5d],Tags:["vbonedra.small_fireball-fire_blast"]}

execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,-0.35d,0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.35d,0d,0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.35d,0.35d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,0.35d,-0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.35d,0d,-0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.35d,-0.35d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,-0.35d,-0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.35d,0d,-0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.35d,-0.35d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0d,0.35d,0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.35d,0d,0.35d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.35d,0.35d,0d],Tags:["vbonedra.small_fireball-fire_blast"]}

execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.25d,0.25d,0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.25d,-0.25d,0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.25d,0.25d,-0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.25d,-0.25d,-0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.25d,0.25d,-0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.25d,-0.25d,0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[0.25d,0.25d,0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
execute if predicate {condition:random_chance,chance:0.5} run summon small_fireball ~ ~ ~ {Motion:[-0.25d,-0.25d,-0.25d],Tags:["vbonedra.small_fireball-fire_blast"]}
