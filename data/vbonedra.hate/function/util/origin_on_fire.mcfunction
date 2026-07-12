execute on origin if predicate {condition:entity_properties,entity:this,predicate:{flags:{is_on_fire:true}}} run return 1
execute on origin if data entity @s HasVisualFire run return 1
return 0