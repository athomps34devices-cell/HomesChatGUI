scoreboard players operation #pid dh_tmp = @s dh_id
scoreboard players operation #slot dh_tmp = @s sethome

# Remove existing home marker for this player & slot
execute as @e[type=marker,tag=dh_home] if score @s dh_id = #pid dh_tmp if score @s dh_tmp = #slot dh_tmp run kill @s

# Summon new marker at player's exact position and rotation
execute at @s run summon marker ~ ~ ~ {Tags:["dh_home","dh_new"]}
scoreboard players operation @e[type=marker,tag=dh_new,limit=1] dh_id = #pid dh_tmp
scoreboard players operation @e[type=marker,tag=dh_new,limit=1] dh_tmp = #slot dh_tmp
tag @e[type=marker,tag=dh_new] remove dh_new

tellraw @s ["",{"text":"[Homes] ","color":"gold"},{"text":"Saved Home #","color":"green"},{"score":{"name":"#slot","objective":"dh_tmp"},"color":"green"},{"text":"!","color":"green"}]
