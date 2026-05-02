# N为portal法向量，V为点积
# Define the vectors

scoreboard players operation #vector.dot_product.u.0 portal.math.input = @s portal.last_motion_x
scoreboard players operation #vector.dot_product.u.1 portal.math.input = @s portal.last_motion_y
scoreboard players operation #vector.dot_product.u.2 portal.math.input = @s portal.last_motion_z

#execute store result score #vector.dot_product.u.0 portal.math.input run data get entity @s Motion[0] 1000
#execute store result score #vector.dot_product.u.1 portal.math.input run data get entity @s Motion[1] 1000
#execute store result score #vector.dot_product.u.2 portal.math.input run data get entity @s Motion[2] 1000

scoreboard players operation #vector.dot_product.v.0 portal.math.input = @n[type=item_display,predicate=portal:portal,distance=..1] portal.normal_x
scoreboard players operation #vector.dot_product.v.1 portal.math.input = @n[type=item_display,predicate=portal:portal,distance=..1] portal.normal_y
scoreboard players operation #vector.dot_product.v.2 portal.math.input = @n[type=item_display,predicate=portal:portal,distance=..1] portal.normal_z

# Perform dot product operation （V_entity 点乘 N）
function portal:math/vector/dot_product

scoreboard players operation #vector.dot_product portal.math.output /= #1000 num

#tellraw @a {"score":{"name":"#vector.dot_product","objective":"portal.math.output"}}

# 垂直分量（v_perp = V*N）
#x
scoreboard players operation #perp_x portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #perp_x portal.motion *= #vector.dot_product.v.0 portal.math.input
scoreboard players operation #perp_x portal.motion /= #1000 num

#y
scoreboard players operation #perp_y portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #perp_y portal.motion *= #vector.dot_product.v.1 portal.math.input
scoreboard players operation #perp_y portal.motion /= #1000 num

#z
scoreboard players operation #perp_z portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #perp_z portal.motion *= #vector.dot_product.v.2 portal.math.input
scoreboard players operation #perp_z portal.motion /= #1000 num

# 平行分量（V_para = V-V_perp）
# X分量
scoreboard players operation #para_x portal.motion = #vector.dot_product.u.0 portal.math.input
scoreboard players operation #para_x portal.motion -= #perp_x portal.motion

# Y分量
scoreboard players operation #para_y portal.motion = #vector.dot_product.u.1 portal.math.input
scoreboard players operation #para_y portal.motion -= #perp_y portal.motion

# Z分量
scoreboard players operation #para_z portal.motion = #vector.dot_product.u.2 portal.math.input
scoreboard players operation #para_z portal.motion -= #perp_z portal.motion

# 调试输出

#execute as @n[type=item_display,predicate=portal:portal,distance=..0.5] run tellraw @a [\
#  {"text":"法向量: [","color":"yellow"},\
#  {"score":{"name":"@s","objective":"portal.normal_x"},"color":"red"},{"text":",","color":"yellow"},\
#  {"score":{"name":"@s","objective":"portal.normal_y"},"color":"green"},{"text":",","color":"yellow"},\
#  {"score":{"name":"@s","objective":"portal.normal_z"},"color":"blue"},{"text":"]","color":"yellow"}\
#]
