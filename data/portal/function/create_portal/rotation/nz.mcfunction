execute as @s[type=!item_display] run return run tellraw @a {"text":"Not a Portal","color":"red"}
execute unless score @s portal.alignment matches 0 run function portal:create_portal/rotation/transformation/default
tp @s ~ ~ ~ 180 0.0
scoreboard players set @s portal.normal_x 0
scoreboard players set @s portal.normal_y 0
scoreboard players set @s portal.normal_z -1000
scoreboard players set @s portal.alignment 0

function #bs.hitbox:set_entity {with:{width:0.5,height:2,depth:1}}