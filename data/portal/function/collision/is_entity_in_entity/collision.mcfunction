#portal.collision.target

function portal:collision/get_entity_size/

scoreboard players operation #s.x.max portal.tmp = #en.x.max portal.tmp
scoreboard players operation #s.y.max portal.tmp = #en.y.max portal.tmp
scoreboard players operation #s.z.max portal.tmp = #en.z.max portal.tmp

scoreboard players operation #s.x.min portal.tmp = #en.x.min portal.tmp
scoreboard players operation #s.y.min portal.tmp = #en.y.min portal.tmp
scoreboard players operation #s.z.min portal.tmp = #en.z.min portal.tmp

execute as @n[tag=portal.collision.target] run function portal:collision/get_entity_size/
tag @n[tag=portal.collision.target] remove portal.collision.target

#tellraw @a ["info: \n",\
{score:{name:"#s.x.max",objective:"portal.tmp"}},", ",\
{score:{name:"#s.y.max",objective:"portal.tmp"}},", ",\
{score:{name:"#s.z.max",objective:"portal.tmp"}},", ",\
{score:{name:"#s.x.min",objective:"portal.tmp"}},", ",\
{score:{name:"#s.y.min",objective:"portal.tmp"}},", ",\
{score:{name:"#s.z.min",objective:"portal.tmp"}},"\n",\
{score:{name:"#i",objective:"bs.ctx"}},", ",\
{score:{name:"#j",objective:"bs.ctx"}},", ",\
{score:{name:"#k",objective:"bs.ctx"}},", ",\
{score:{name:"#x",objective:"bs.ctx"}},", ",\
{score:{name:"#y",objective:"bs.ctx"}},", ",\
{score:{name:"#z",objective:"bs.ctx"}},", ",\
]

# check aabb vs aabb collision
execute \
  if score #en.x.min portal.tmp < #s.x.max portal.tmp \
  if score #en.x.max portal.tmp > #s.x.min portal.tmp \
  if score #en.y.min portal.tmp < #s.y.max portal.tmp \
  if score #en.y.max portal.tmp > #s.y.min portal.tmp \
  if score #en.z.min portal.tmp < #s.z.max portal.tmp \
  if score #en.z.max portal.tmp > #s.z.min portal.tmp \
run return 1

#say false

return fail