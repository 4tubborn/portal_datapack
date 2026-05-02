#execute if data storage bs:out {raycast:{hit_normal:[1,0,0]}} run say yes
#tellraw @a ["face: ",{score:{name:"$raycast.hit_face","objective":"bs.lambda"}}]

execute if score $raycast.hit_face bs.lambda matches 5 run return run execute positioned ~0.05 ~ ~0.5 run function portal:create_portal/rotation/px
execute if score $raycast.hit_face bs.lambda matches 4 run return run execute positioned ~0.95 ~ ~0.5 run function portal:create_portal/rotation/nx
execute if score $raycast.hit_face bs.lambda matches 3 run return run execute positioned ~0.5 ~ ~0.05 run function portal:create_portal/rotation/pz
execute if score $raycast.hit_face bs.lambda matches 2 run return run execute positioned ~0.5 ~ ~0.95 run function portal:create_portal/rotation/nz

execute if score $raycast.hit_face bs.lambda matches 1 if entity @p[y_rotation=-135..-45] run return run execute positioned ~1 ~0.05 ~0.5 run function portal:create_portal/rotation/py_ground/px
execute if score $raycast.hit_face bs.lambda matches 1 if entity @p[y_rotation=45..135] run return run execute positioned ~ ~0.05 ~0.5 run function portal:create_portal/rotation/py_ground/nx
execute if score $raycast.hit_face bs.lambda matches 1 if entity @p[y_rotation=-45..45] run return run execute positioned ~0.5 ~0.05 ~1 run function portal:create_portal/rotation/py_ground/pz
execute if score $raycast.hit_face bs.lambda matches 1 if entity @p[y_rotation=..-135] run return run execute positioned ~0.5 ~0.05 ~ run function portal:create_portal/rotation/py_ground/nz
execute if score $raycast.hit_face bs.lambda matches 1 if entity @p[y_rotation=135..] run return run execute positioned ~0.5 ~0.05 ~ run function portal:create_portal/rotation/py_ground/nz


execute if score $raycast.hit_face bs.lambda matches 0 if entity @p[y_rotation=-135..-45] run return run execute positioned ~1 ~0.95 ~0.5 run function portal:create_portal/rotation/ny_ground/px
execute if score $raycast.hit_face bs.lambda matches 0 if entity @p[y_rotation=45..135] run return run execute positioned ~ ~0.95 ~0.5 run function portal:create_portal/rotation/ny_ground/nx
execute if score $raycast.hit_face bs.lambda matches 0 if entity @p[y_rotation=-45..45] run return run execute positioned ~0.5 ~0.95 ~1 run function portal:create_portal/rotation/ny_ground/pz
execute if score $raycast.hit_face bs.lambda matches 0 if entity @p[y_rotation=..-135] run return run execute positioned ~0.5 ~0.95 ~ run function portal:create_portal/rotation/ny_ground/nz
execute if score $raycast.hit_face bs.lambda matches 0 if entity @p[y_rotation=135..] run return run execute positioned ~0.5 ~0.95 ~ run function portal:create_portal/rotation/ny_ground/nz

#execute if score $raycast.hit_face bs.lambda matches 0 run return run execute positioned ~0.5 ~0.95 ~1 run function portal:create_portal/rotation/ny