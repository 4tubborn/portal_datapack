advancement revoke @s only portal_gun:blue_portal


#tellraw @a {storage:"bs:out",nbt:"raycast.hit_normal"}

function #bs.view:at_block_placement {run:"function portal_gun:blue/_",with:{max_distance:10}}