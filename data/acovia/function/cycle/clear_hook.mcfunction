schedule clear acovia:cycle/clear_hook
schedule function acovia:cycle/clear_hook 1200

advancement revoke @a[advancements={acovia:item_hook/use_control_panel=true}] only acovia:item_hook/use_control_panel
advancement revoke @a[advancements={acovia:tick_listener/trigger_command_poi=true}] only acovia:tick_listener/trigger_command_poi

# 1 tick 重激活因掉线丢失时的兜底（每 60 秒）
execute if entity @a[tag=acovia_rearm] run function acovia:item/rearm_control_panel
