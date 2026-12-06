execute as @a[tag=acovia_rearm,predicate=acovia:has_control_panel_mainhand] run item modify entity @s weapon.mainhand acovia:armed_control_panel
execute as @a[tag=acovia_rearm,predicate=acovia:has_control_panel_offhand] run item modify entity @s weapon.offhand acovia:armed_control_panel
tag @a remove acovia_rearm
