#scoreboard players reset @s bs.width
#scoreboard players reset @s bs.height

#function #bs.hitbox:bake_entity
#tellraw @a ["in bs: ",{"storage":"bs:out",nbt:"hitbox"}]
#execute if score @s bs.depth <= @s bs.width store result storage portal:hitbox the_teleported.x float 0.0000001 run scoreboard players get @s bs.width
#execute if score @s bs.depth > @s bs.width store result storage portal:hitbox the_teleported.x float 0.000001 run scoreboard players get @s bs.depth

#scoreboard players operation #t portal.tmp = @s bs.height
#scoreboard players operation #t portal.tmp *= #2 num
#execute store result storage portal:hitbox the_teleported.y float 0.0000001 run scoreboard players get #t portal.tmp

function #bs.hitbox:get_entity
#tellraw @a ["bs:out: ",{storage:"bs:out",nbt:"hitbox"}]

#tellraw @a ["width: ",{score:{name:"@s",objective:"bs.width"}},{text:" "},\
"height: ",{score:{name:"@s",objective:"bs.height"}},{text:" "}]

#tellraw @a ["stor: ",{storage:"portal:hitbox",nbt:"the_teleported"}]