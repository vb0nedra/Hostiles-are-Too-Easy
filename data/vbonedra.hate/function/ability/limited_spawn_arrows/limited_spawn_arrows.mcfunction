## lower arrow count
scoreboard players remove @s vbonedra.skeleton-arrow-count 1

## check if could still use bow
# set infinite arrows if bow enchanted
execute if predicate {condition:entity_properties,entity:this,predicate:{slots:{"weapon.*":{predicates:{enchantments:[{enchantments:[power,punch,flame,infinity,unbreaking,mending]}]}}}}} run return run tag @s remove vbonedra.hate-ability-limited_spawn_arrows
# if ran out of arrows
execute if score @s vbonedra.skeleton-arrow-count matches 1.. run return 0
# break bow
execute if items entity @s weapon.mainhand bow run item replace entity @s weapon.mainhand with air
particle item{item:bow} ~ ~1 ~ 0.1 0.1 0.1 0.05 15
playsound entity.item.break hostile @a ~ ~ ~ 1 1 0

# TODO: add offhand support, though mayeb not. idk