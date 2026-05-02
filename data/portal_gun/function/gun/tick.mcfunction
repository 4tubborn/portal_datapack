execute unless items entity @s weapon.mainhand recovery_compass[custom_data~{portal_gun:true}] run \
return run function portal_gun:gun/end

advancement revoke @s only portal_gun:gun_tick
tp @n[type=interaction,tag=portal.interaction] ~ ~-5 ~