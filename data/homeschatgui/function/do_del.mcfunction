scoreboard players operation #pid dh_tmp = @s dh_id
scoreboard players operation #slot dh_tmp = @s delhome
scoreboard players set #found dh_tmp 0

execute as @e[type=marker,tag=dh_home] if score @s dh_id = #pid dh_tmp if score @s dh_tmp = #slot dh_tmp run scoreboard players set #found dh_tmp 1
execute as @e[type=marker,tag=dh_home] if score @s dh_id = #pid dh_tmp if score @s dh_tmp = #slot dh_tmp run kill @s

execute if score #found dh_tmp matches 1 run tellraw @s ["",{"text":"[Homes] ","color":"gold"},{"text":"Deleted Home #","color":"yellow"},{"score":{"name":"#slot","objective":"dh_tmp"},"color":"yellow"},{"text":".","color":"yellow"}]
execute if score #found dh_tmp matches 0 run tellraw @s ["",{"text":"[Homes] ","color":"gold"},{"text":"Home #","color":"red"},{"score":{"name":"#slot","objective":"dh_tmp"},"color":"red"},{"text":" was already empty.","color":"red"}]
