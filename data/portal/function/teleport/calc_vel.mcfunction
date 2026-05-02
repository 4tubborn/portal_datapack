execute if entity @s[tag=portal.in_blue] as @n[type=item_display,tag=portal.orange_portal] run function portal:teleport/get_exit_normal
execute if entity @s[tag=portal.in_orange] as @n[type=item_display,tag=portal.blue_portal] run function portal:teleport/get_exit_normal

# X分量
scoreboard players operation #new_perp_x portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #new_perp_x portal.motion *= #-1 num
scoreboard players operation #new_perp_x portal.motion *= #exit_normal portal.normal_x
scoreboard players operation #new_perp_x portal.motion /= #1000 num

# y分量
scoreboard players operation #new_perp_y portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #new_perp_y portal.motion *= #-1 num
scoreboard players operation #new_perp_y portal.motion *= #exit_normal portal.normal_y
scoreboard players operation #new_perp_y portal.motion /= #1000 num

# z分量
scoreboard players operation #new_perp_z portal.motion = #vector.dot_product portal.math.output
scoreboard players operation #new_perp_z portal.motion *= #-1 num



scoreboard players operation #new_perp_z portal.motion *= #exit_normal portal.normal_z
scoreboard players operation #new_perp_z portal.motion /= #1000 num

#tellraw @a {"score":{"name":"#new_perp_z","objective":"portal.motion"}}

# 计算最终速度：V_final = V_para + V_perp_new
scoreboard players operation @s portal.vel_x = #para_x portal.motion
scoreboard players operation @s portal.vel_x += #new_perp_x portal.motion

scoreboard players operation @s portal.vel_y = #para_y portal.motion
scoreboard players operation @s portal.vel_y += #new_perp_y portal.motion

scoreboard players operation @s portal.vel_z = #para_z portal.motion
scoreboard players operation @s portal.vel_z += #new_perp_z portal.motion