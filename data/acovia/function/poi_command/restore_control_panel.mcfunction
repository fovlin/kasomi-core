function acovia:poi_command/reserved_state
execute if score @s acovia_restore matches 1 run function acovia:item/restore_mainhand
execute if score @s acovia_restore matches 2 run function acovia:item/restore_offhand
execute if score @s acovia_restore matches 3 run function acovia:item/restore_inventory
execute if score @s acovia_restore matches 4 run function acovia:item/restore_mainhand
execute if score @s acovia_restore matches 4 run function acovia:item/restore_offhand
scoreboard players reset @s acovia_restore
