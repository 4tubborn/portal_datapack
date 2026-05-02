execute as @n[tag=portal.teleporting] run function portal:teleport/set_pos/get_hitbox/

tellraw @a [{score:{name:"@s",objective:"bs.width"}},{text:" "},\
{score:{name:"@s",objective:"bs.height"}},{text:" "}]

execute if score @s portal.normal_y matches -1000 run return run tp @n[tag=portal.teleporting] ~ ~-2 ~
execute if score @s portal.normal_y matches 1000 run return run tp @n[tag=portal.teleporting] ~ ~ ~
tp @n[tag=portal.teleporting] ^ ^ ^0.3

#function portal:teleport/set_pos/_ with storage portal:hitbox the_teleported