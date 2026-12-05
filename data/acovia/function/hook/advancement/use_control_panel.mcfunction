advancement revoke @s only acovia:item_hook/use_control_panel
execute if predicate acovia:has_control_panel_mainhand run loot replace entity @s weapon.mainhand loot acovia:item/control_panel
execute if predicate acovia:has_control_panel_offhand run loot replace entity @s weapon.offhand loot acovia:item/control_panel
dialog show @s acovia:menu
