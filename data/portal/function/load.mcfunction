scoreboard objectives add num dummy
scoreboard players set #1000 num 1000
scoreboard players set #10000 num 10000
scoreboard players set #100000 num 100000
scoreboard players set #1000000 num 1000000
scoreboard players set #1 num 1
scoreboard players set #-1 num -1
scoreboard players set #10 num 10
scoreboard players set #100 num 100
scoreboard players set #2 num 2
#portal的法线
scoreboard objectives add portal.normal_x dummy
scoreboard objectives add portal.normal_y dummy
scoreboard objectives add portal.normal_z dummy
#portal的alignment（居中或底部）
scoreboard objectives add portal.alignment dummy
#动量的垂直与水平分量（通过虚拟玩家保存）
scoreboard objectives add portal.motion dummy
#速度
scoreboard objectives add portal.vel_x dummy
scoreboard objectives add portal.vel_y dummy
scoreboard objectives add portal.vel_z dummy
#传送冷却
scoreboard objectives add portal.tp_cooldown dummy
#用于数学计算（点积）
scoreboard objectives add portal.math.input dummy
scoreboard objectives add portal.math.output dummy
#存储实体上一刻的Motion
scoreboard objectives add portal.last_motion_x dummy
scoreboard objectives add portal.last_motion_y dummy
scoreboard objectives add portal.last_motion_z dummy

scoreboard objectives add portal.tmp dummy