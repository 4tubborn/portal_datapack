function #bs.hitbox:bake_entity
execute store result storage portal:hitbox the_teleported.x float 0.0000001 run scoreboard players get @s bs.width
scoreboard players operation #t portal.tmp = @s bs.height
scoreboard players operation #t portal.tmp *= #2 num
execute store result storage portal:hitbox the_teleported.y float 0.0000001 run scoreboard players get #t portal.tmp
execute unless score @s bs.depth > @s bs.width run execute store result storage portal:hitbox the_teleported.y float 0.000001 run scoreboard players get @s bs.depth

