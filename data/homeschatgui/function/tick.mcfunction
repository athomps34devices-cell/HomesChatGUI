execute as @a unless score @s dh_id matches 1.. run scoreboard players operation @s dh_id = #counter dh_next_id
execute as @a if score @s dh_id = #counter dh_next_id run scoreboard players add #counter dh_next_id 1

scoreboard players enable @a homes
scoreboard players enable @a home
scoreboard players enable @a sethome
scoreboard players enable @a delhome

execute as @a[scores={homes=1..}] run function homeschatgui:open_menu
scoreboard players reset @a[scores={homes=1..}] homes

execute as @a[scores={home=99}] run function homeschatgui:open_menu
execute as @a[scores={home=1..10}] run function homeschatgui:do_tp
scoreboard players reset @a[scores={home=1..}] home

execute as @a[scores={sethome=1..10}] run function homeschatgui:do_set
scoreboard players reset @a[scores={sethome=1..}] sethome

execute as @a[scores={delhome=1..10}] run function homeschatgui:do_del
scoreboard players reset @a[scores={delhome=1..}] delhome
