## tag
tag @s add vbonedra.hate-skeleton


## ability
tag @s add vbonedra.hate-ability-hunt-skeleton
tag @s add vbonedra.hate-ability-entity_conversion-wither_skeleton-burning_lava
tag @s add vbonedra.hate-ability-limited_spawn_arrows


## score
execute store result score pos_y vbonedra.temp run data get entity @s Pos[1]
execute store result score @s vbonedra.skeleton-arrow-count run random value 3..5
execute if score pos_y vbonedra.temp matches ..64 if predicate {condition:random_chance,chance:0.5} run scoreboard players add @s vbonedra.skeleton-arrow-count 1
execute if score pos_y vbonedra.temp matches ..32 if predicate {condition:random_chance,chance:0.5} run scoreboard players add @s vbonedra.skeleton-arrow-count 1
execute if score pos_y vbonedra.temp matches ..0 if predicate {condition:random_chance,chance:0.5} run scoreboard players add @s vbonedra.skeleton-arrow-count 1
execute if score pos_y vbonedra.temp matches ..-32 if predicate {condition:random_chance,chance:0.5} run scoreboard players add @s vbonedra.skeleton-arrow-count 1


## attributes
attribute @s attack_damage base set 6.0
attribute @s max_health base set 6.0
execute if score pos_y vbonedra.temp matches ..0 run attribute @s max_health base set 12.0
execute if predicate {condition:random_chance,chance:0.5} run attribute @s max_health modifier add vbonedra:hate-max_health-buff 0.5 add_multiplied_total


## melee weapon
# if melee weapon
execute if predicate {condition:random_chance,chance:0.25} run loot replace entity @s weapon.mainhand loot vbonedra.hate:equipment/skeleton_melee_weapon

