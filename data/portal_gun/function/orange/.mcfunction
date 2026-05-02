advancement revoke @s only portal_gun:orange_portal

#tellraw @a {storage:"bs:out",nbt:"raycast.hit_normal"}

function #bs.view:at_block_placement {run:"function portal_gun:orange/_",with:{max_distance:10}}