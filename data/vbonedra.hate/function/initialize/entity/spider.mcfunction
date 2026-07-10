## tag
tag @s add vbonedra.hate-spider


## ability
tag @s add vbonedra.hate-ability-hunt-spider
tag @s add vbonedra.hate-ability-web


## effect
execute if predicate {condition:random_chance,chance:0.2} run effect give @s weaving infinite 0 true


## score
execute store result score @s vbonedra.spider-web-count run random value 1..3
scoreboard players set @s vbonedra.spider-web-cooldown 0

