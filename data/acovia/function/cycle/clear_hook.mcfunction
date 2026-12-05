schedule clear acovia:cycle/clear_hook
schedule function acovia:cycle/clear_hook 1200

advancement revoke @a[advancements={acovia:item_hook/use_control_panel=true}] only acovia:item_hook/use_control_panel
advancement revoke @a[advancements={acovia:tick_listener/selected_job=true}] only acovia:tick_listener/selected_job
advancement revoke @a[advancements={acovia:tick_listener/selected_server=true}] only acovia:tick_listener/selected_server
