execute as @e[tag=portal.can_reset_fall] run attribute @s fall_damage_multiplier base reset
tag @e[tag=portal.can_reset_fall] remove portal.reset_fall
tag @e[tag=portal.can_reset_fall] remove portal.can_reset_fall