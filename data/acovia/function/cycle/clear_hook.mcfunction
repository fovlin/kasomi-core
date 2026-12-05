schedule clear acovia:cycle/clear_hook
schedule function acovia:cycle/clear_hook 1200

advancement revoke @a[advancements={acovia:item_hook/use_control_panel_mainhand=true}] only acovia:item_hook/use_control_panel_mainhand
advancement revoke @a[advancements={acovia:item_hook/use_control_panel_offhand=true}] only acovia:item_hook/use_control_panel_offhand
advancement revoke @a[advancements={acovia:item_hook/use_control_panel_fallback=true}] only acovia:item_hook/use_control_panel_fallback
advancement revoke @a[advancements={acovia:tick_listener/trigger_command_poi=true}] only acovia:tick_listener/trigger_command_poi
