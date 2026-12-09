scoreboard objectives add dh_id dummy
scoreboard objectives add dh_next_id dummy
scoreboard objectives add dh_tmp dummy
scoreboard objectives add home trigger
scoreboard objectives add homes trigger
scoreboard objectives add sethome trigger
scoreboard objectives add delhome trigger

execute unless score #counter dh_next_id matches 1.. run scoreboard players set #counter dh_next_id 1
