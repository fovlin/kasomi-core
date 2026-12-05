advancement revoke @s only acovia:item_hook/use_control_panel
execute if predicate acovia:has_control_panel_mainhand run scoreboard players set @s command_poi 32
execute unless predicate acovia:has_control_panel_mainhand if predicate acovia:has_control_panel_offhand run scoreboard players set @s command_poi 33
execute unless predicate acovia:has_control_panel_mainhand unless predicate acovia:has_control_panel_offhand run scoreboard players set @s command_poi 34
dialog show @s acovia:menu
