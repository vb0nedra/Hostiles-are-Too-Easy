## tag
tag @s add vbonedra.hate-creeper


## ability
tag @s add vbonedra.hate-ability-leap-explosion
tag @s add vbonedra.hate-ability-explode_in_fire


## score
scoreboard players set @s vbonedra.creeper-fuse 0


## data
execute if score world_progression vbonedra.const >= hardmode vbonedra.const if predicate {condition:random_chance,chance:0.5} run data modify entity @s powered set value true

## variant TODO: add variants
# stalker

# infernal
