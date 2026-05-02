execute as @n[type=pig] run function #bs.hitbox:bake_entity
tellraw @a [{score:{name:"@n[type=pig]",objective:"bs.width"}},{text:" "},\
{score:{name:"@n[type=pig]",objective:"bs.height"}},{text:" "}]