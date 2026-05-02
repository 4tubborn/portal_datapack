execute as @s[type=!item_display] run return run tellraw @a {"text":"Not a Portal","color":"red"}
execute unless score @s portal.alignment matches 1 run function portal:create_portal/rotation/transformation/y
tp @s ~ ~ ~ 0.0 90
scoreboard players set @s portal.normal_x 0
scoreboard players set @s portal.normal_y -1000
scoreboard players set @s portal.normal_z 0
scoreboard players set @s portal.alignment 1

function #bs.hitbox:set_entity {with:{width:1,height:0.5,depth:2}}