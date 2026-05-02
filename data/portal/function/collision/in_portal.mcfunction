#执行者为传送门
tag @s add portal.collision.target
execute as @e[distance=..3,type=!#portal:cannot_teleport,tag=!portal.not_teleport,tag=!portal.collision.target] \
if function portal:collision/is_entity_in_entity/collision \
run function portal:teleport/