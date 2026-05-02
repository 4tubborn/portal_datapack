#scoreboard players set #s portal.math.input #(scaling)

scoreboard players operation #vector.dot_product portal.math.output = #vector.dot_product.u.0 portal.math.input
scoreboard players operation #vector.dot_product portal.math.output *= #vector.dot_product.v.0 portal.math.input
scoreboard players operation #t portal.math.input = #vector.dot_product.u.1 portal.math.input
scoreboard players operation #t portal.math.input *= #vector.dot_product.v.1 portal.math.input
scoreboard players operation #vector.dot_product portal.math.output += #t portal.math.input
scoreboard players operation #t portal.math.input = #vector.dot_product.u.2 portal.math.input
scoreboard players operation #t portal.math.input *= #vector.dot_product.v.2 portal.math.input
scoreboard players operation #vector.dot_product portal.math.output += #t portal.math.input
#return run scoreboard players operation #vector.dot_product portal.math.output /= #s portal.math.input