execute at @s run function bs.hitbox:utils/get_entity_size

# check aabb vs aabb collision
execute \
  if score #x bs.ctx < #s.x.max portal.tmp \
  if score #i bs.ctx > #s.x.min portal.tmp \
  if score #y bs.ctx < #s.y.max portal.tmp \
  if score #j bs.ctx > #s.y.min portal.tmp \
  if score #z bs.ctx < #s.z.max portal.tmp \
  if score #k bs.ctx > #s.z.min portal.tmp \
run return 1

return fail

#execute if data storage bs:ctx _[0] run return run function portal:collision/is_entity_in_entities/check/shape