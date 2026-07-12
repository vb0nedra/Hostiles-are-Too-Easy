## swap
# melee
execute if function vbonedra.hate:ability/swap_weapon/target_nearby run \
return run execute if items entity @s weapon.offhand bow run item replace entity @s weapon.offhand with air
# ranged
return run execute unless items entity @s weapon.offhand bow run loot replace entity @s weapon.offhand loot vbonedra.hate:equipment/ranged_weapon/bow_unenchanted