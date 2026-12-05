advancement revoke @s only acovia:tick_listener/selected_server
execute if score @s acovia_server matches 1 run function acovia:transfer/acovia
execute if score @s acovia_server matches 2 run function acovia:transfer/login
scoreboard players reset @s acovia_server
