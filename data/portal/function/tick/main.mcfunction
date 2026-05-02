#execute \
    as @e[type=item_display,predicate=portal:portal] positioned as @s \
    at @n[distance=..1,type=!#portal:cannot_teleport,tag=!portal.not_teleport] \
        if function portal:collision/in_portal \
    as @n[distance=..1,type=!#portal:cannot_teleport,tag=!portal.not_teleport] at @s run \
function portal:teleport/

execute as @e[type=item_display,predicate=portal:portal] at @s run function portal:collision/in_portal

#若不在portal附近则去掉not_leave_portal
execute as @e[tag=portal.not_leave_portal,limit=10] at @s if function portal:collision/away_portal run tag @s remove portal.not_leave_portal
execute as @e[tag=portal.not_teleport,tag=!portal.not_leave_portal] run function portal:tick/cooldown

#若实体在portal附近则保存其Motion
execute \
 positioned as @e[type=item_display,predicate=portal:portal] as @e[distance=..4,tag=!portal.not_teleport,type=!#portal:cannot_teleport,limit=50] \
run function portal:tick/store_motion
#临时的防止摔落伤害的办法
#execute as @e[type=!#portal:cannot_teleport] run attribute @s fall_damage_multiplier base set 0
#execute as @e[tag=portal.reset_fall,predicate=portal:on_ground,limit=5] run tag @s add portal.can_reset_fall
#schedule function portal:tick/reset_safe_fall 1t
#execute as @a run tellraw @a {entity:"@s",nbt:"Motion"}