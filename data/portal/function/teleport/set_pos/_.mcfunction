$execute if score @s portal.normal_y matches -1000 run return run tp @n[tag=portal.teleporting] ~ ~-$(y) ~
execute if score @s portal.normal_y matches 1000 run return run tp @n[tag=portal.teleporting] ~ ~ ~
$tp @n[tag=portal.teleporting] ^ ^ ^$(x)