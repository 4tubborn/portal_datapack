tellraw @a [[{text:"",color:"green"},{selector:"@s"},{text:"'s Motion: "},\
{score:{name:"@s",objective:"portal.last_motion_x"}},{text:" "},\
{score:{name:"@s",objective:"portal.last_motion_y"}},{text:" "},\
{score:{name:"@s",objective:"portal.last_motion_z"}}]]

tellraw @a [\
  {"text":"点积: ","color":"yellow"},{"score":{"name":"#vector.dot_product","objective":"portal.math.output"},"color":"gold"},\
  {"text":" | 垂直分量: [","color":"yellow"},\
  {"score":{"name":"#perp_x","objective":"portal.motion"},"color":"red"},{"text":",","color":"yellow"},\
  {"score":{"name":"#perp_y","objective":"portal.motion"},"color":"green"},{"text":",","color":"yellow"},\
  {"score":{"name":"#perp_z","objective":"portal.motion"},"color":"blue"},{"text":"]","color":"yellow"},\
  {"text":" | 平行分量: [","color":"yellow"},\
  {"score":{"name":"#para_x","objective":"portal.motion"},"color":"red"},{"text":",","color":"yellow"},\
  {"score":{"name":"#para_y","objective":"portal.motion"},"color":"green"},{"text":",","color":"yellow"},\
  {"score":{"name":"#para_z","objective":"portal.motion"},"color":"blue"},{"text":"]","color":"yellow"}\
]

tellraw @a [{text:"ENTRY_NORMAL: "},\
{score:{name:"@n[type=item_display,predicate=portal:portal,distance=..1]",objective:"portal.normal_x"}},{text:" "},\
{score:{name:"@n[type=item_display,predicate=portal:portal,distance=..1]",objective:"portal.normal_y"}},{text:" "},\
{score:{name:"@n[type=item_display,predicate=portal:portal,distance=..1]",objective:"portal.normal_z"}},{text:" "}\
]

tellraw @a [{text:"EXIT_NORMAL: "},\
{score:{name:"#exit_normal",objective:"portal.normal_x"}},{text:" "},\
{score:{name:"#exit_normal",objective:"portal.normal_y"}},{text:" "},\
{score:{name:"#exit_normal",objective:"portal.normal_z"}},{text:" "}\
]

tellraw @a [{text:"Velocity: "},\
    {score:{name:"@s",objective:"portal.vel_x"}},{text:" "},\
    {score:{name:"@s",objective:"portal.vel_y"}},{text:" "},\
    {score:{name:"@s",objective:"portal.vel_z"}},{text:" "},\
]