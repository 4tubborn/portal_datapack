#tp @s ~ ~ ~

scoreboard players operation $x player_motion.api.launch = @s portal.vel_x
scoreboard players operation $y player_motion.api.launch = @s portal.vel_y
scoreboard players operation $z player_motion.api.launch = @s portal.vel_z

scoreboard players operation $x player_motion.api.launch *= #10 num
scoreboard players operation $y player_motion.api.launch *= #10 num
scoreboard players operation $z player_motion.api.launch *= #10 num

#tellraw @a [{text:"Player: "},{score:{name:"$x",objective:"player_motion.api.launch"}},{text:" "},\
#{score:{name:"$y",objective:"player_motion.api.launch"}},{text:" "},\
#{score:{name:"$z",objective:"player_motion.api.launch"}},{text:" "}\
#]

function player_motion:api/launch_xyz