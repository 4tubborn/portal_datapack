#执行者为非portal实体
execute unless entity @e[type=item_display,predicate=portal:portal,distance=..5] run return 1

tag @s add portal.collision.target
execute as @e[type=item_display,predicate=portal:portal,distance=..5] \
if function portal:collision/is_entity_in_entity/collision \
run return fail
return 1