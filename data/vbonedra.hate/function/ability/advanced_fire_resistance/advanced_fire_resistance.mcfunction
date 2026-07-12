## condition
# has no fire resistance
execute if predicate {condition:entity_properties,entity:this,predicate:{effects:{fire_resistance:{duration:{min:1}}}}} run return 0
# on fire
execute if predicate {condition:entity_properties,entity:this,predicate:{flags:{is_on_fire:false}}} run return 0

## effetc
effect give @s fire_resistance 40 0 true
