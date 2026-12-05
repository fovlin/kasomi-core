advancement revoke @s only acovia:tick_listener/trigger_command_poi
scoreboard players add @s command_poi 0
scoreboard players enable @s command_poi

execute if score @s command_poi matches 0 run return run function acovia:poi_command/initialize_player
execute if score @s command_poi matches 32 run return run function acovia:poi_command/restore_mainhand
execute if score @s command_poi matches 33 run return run function acovia:poi_command/restore_offhand
execute if score @s command_poi matches 34 run return run function acovia:poi_command/restore_inventory
execute if score @s command_poi matches 64 run return run function acovia:poi_command/select_warrior
execute if score @s command_poi matches 65 run return run function acovia:poi_command/select_miner
execute if score @s command_poi matches 66 run return run function acovia:poi_command/select_farmer
execute if score @s command_poi matches 67 run return run function acovia:poi_command/select_fisher
execute if score @s command_poi matches 68 run return run function acovia:poi_command/select_builder
execute if score @s command_poi matches 69 run return run function acovia:poi_command/select_redstone_engineer
execute if score @s command_poi matches 70 run return run function acovia:poi_command/select_explorer
execute if score @s command_poi matches 71 run return run function acovia:poi_command/select_trader
execute if score @s command_poi matches 72 run return run function acovia:poi_command/select_alchemist
execute if score @s command_poi matches 95 run return run function acovia:poi_command/leave_job
execute if score @s command_poi matches 96 run return run function acovia:poi_command/switch_to_acovia
execute if score @s command_poi matches 97 run return run function acovia:poi_command/switch_to_login

execute if score @s command_poi matches 2..127 run return run function acovia:poi_command/reserved_state

function acovia:poi_command/reserved_state
