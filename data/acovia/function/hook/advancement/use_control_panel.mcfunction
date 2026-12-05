advancement revoke @s only acovia:item_hook/use_control_panel
scoreboard players reset @s acovia_restore
execute if predicate acovia:has_control_panel_mainhand run scoreboard players add @s acovia_restore 1
execute if predicate acovia:has_control_panel_offhand run scoreboard players add @s acovia_restore 2
scoreboard players enable @s acovia_job
scoreboard players enable @s acovia_server
schedule function acovia:item/restore_scheduled 1t
dialog show @s acovia:menu
