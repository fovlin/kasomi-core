advancement revoke @s only acovia:tick_listener/selected_job
execute if score @s acovia_job matches 1 run function acovia:job/set/warrior
execute if score @s acovia_job matches 2 run function acovia:job/set/miner
execute if score @s acovia_job matches 3 run function acovia:job/set/farmer
execute if score @s acovia_job matches 4 run function acovia:job/set/fisher
execute if score @s acovia_job matches 5 run function acovia:job/set/builder
execute if score @s acovia_job matches 6 run function acovia:job/set/redstone
execute if score @s acovia_job matches 7 run function acovia:job/set/explorer
execute if score @s acovia_job matches 8 run function acovia:job/set/trader
execute if score @s acovia_job matches 9 run function acovia:job/set/alchemist
execute if score @s acovia_job matches 10 run function acovia:job/leave
execute if score @s acovia_job matches 1..9 run dialog show @s acovia:job_selected
scoreboard players reset @s acovia_job
