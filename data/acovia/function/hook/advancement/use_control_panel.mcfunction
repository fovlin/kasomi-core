advancement revoke @s only acovia:item_hook/use_control_panel
scoreboard players reset @s acovia_restore
execute if predicate acovia:has_control_panel_mainhand run scoreboard players set @s acovia_restore 1
execute if predicate acovia:has_control_panel_offhand run scoreboard players set @s acovia_restore 2
execute if predicate acovia:has_control_panel_mainhand if predicate acovia:has_control_panel_offhand run scoreboard players set @s acovia_restore 4
execute unless predicate acovia:has_control_panel_mainhand unless predicate acovia:has_control_panel_offhand run scoreboard players set @s acovia_restore 3
dialog show @s acovia:menu
scoreboard players set @s command_poi 32
