execute as @s[type=!item_display] run return run tellraw @a {"text":"Not a Portal","color":"red"}
tp @s ~ ~ ~ 0 0
$scoreboard players set @s portal.normal_x $(nx)
$scoreboard players set @s portal.normal_y $(ny)
$scoreboard players set @s portal.normal_z $(nz)
$function #bs.hitbox:set_entity {with:{$(hitbox)}}