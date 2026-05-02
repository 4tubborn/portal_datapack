# ------------------------------------------------------------------------------------------------------------
# Copyright (c) 2025 Gunivers
#
# This file is part of the Bookshelf project (https://github.com/mcbookshelf/bookshelf).
#
# This source code is subject to the terms of the Mozilla Public License, v. 2.0.
# If a copy of the MPL was not distributed with this file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# Conditions:
# - You may use this file in compliance with the MPL v2.0
# - Any modifications must be documented and disclosed under the same license
#
# For more details, refer to the MPL v2.0.
# ------------------------------------------------------------------------------------------------------------

execute at @s run function bs.hitbox:utils/get_entity_size

scoreboard players operation #s.x.max portal.tmp = #i bs.ctx
scoreboard players operation #s.y.max portal.tmp = #j bs.ctx
scoreboard players operation #s.z.max portal.tmp = #k bs.ctx

scoreboard players operation #s.x.min portal.tmp = #x bs.ctx
scoreboard players operation #s.y.min portal.tmp = #y bs.ctx
scoreboard players operation #s.z.min portal.tmp = #z bs.ctx

scoreboard players operation #m.x portal.tmp = #s.x.max portal.tmp
scoreboard players operation #m.x portal.tmp -= #s.x.min portal.tmp
scoreboard players operation #m.x portal.tmp -= 10000000 bs.const

scoreboard players operation #m.y portal.tmp = #s.y.max portal.tmp
scoreboard players operation #m.y portal.tmp -= #s.y.min portal.tmp
scoreboard players operation #m.y portal.tmp -= 10000000 bs.const

scoreboard players operation #m.z portal.tmp = #s.z.max portal.tmp
scoreboard players operation #m.z portal.tmp -= #s.z.min portal.tmp
scoreboard players operation #m.z portal.tmp -= 10000000 bs.const

execute store result storage portal:tmp x double .0000001 run scoreboard players get #s.x.min portal.tmp
execute store result storage portal:tmp y double .0000001 run scoreboard players get #s.y.min portal.tmp
execute store result storage portal:tmp z double .0000001 run scoreboard players get #s.z.min portal.tmp

execute store result storage portal:tmp dx double .0000001 run scoreboard players get #m.x portal.tmp
execute store result storage portal:tmp dy double .0000001 run scoreboard players get #m.y portal.tmp
execute store result storage portal:tmp dz double .0000001 run scoreboard players get #m.z portal.tmp
#execute store result storage bs:ctx x double .0000001 run scoreboard players operation #l bs.ctx = #x bs.ctx
#execute store result storage bs:ctx y double .0000001 run scoreboard players operation #m bs.ctx = #y bs.ctx
#execute store result storage bs:ctx z double .0000001 run scoreboard players operation #n bs.ctx = #z bs.ctx

#data modify storage bs:ctx _ set value {shape:"#bs.hitbox:get_block_collision",ignored:"#bs.hitbox:can_pass_through"}
return run function portal:collision/is_entity_in_entities/recurse/init with storage portal:tmp