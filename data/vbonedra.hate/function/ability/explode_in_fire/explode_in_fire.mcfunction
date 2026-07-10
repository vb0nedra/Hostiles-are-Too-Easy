## condition
# has no fire resistance
execute unless predicate {condition:entity_properties,entity:this,predicate:{effects:{fire_resistance:{duration:{min:1}}}}} run return 0
# on fire
execute unless predicate {condition:entity_properties,entity:this,predicate:{flags:{is_on_fire:true}}} unless block ~ ~ ~ campfire[lit=true] unless block ~ ~-1 ~ campfire[lit=true] run return 0


## explode
data modify entity @s ignited set value true

tag @s remove vbonedra.hate-ability-explode_in_fire
