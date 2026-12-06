# 隐藏菜单按钮 trigger 命令的聊天反馈
gamerule send_command_feedback false

scoreboard objectives remove acovia_job
scoreboard objectives remove acovia_server
scoreboard objectives add command_poi trigger
scoreboard objectives remove acovia_restore
scoreboard players enable @a command_poi

function acovia:cycle/clear_hook
function acovia:job/setup

# 重启或 reload 后恢复因掉线而卡住的控制面板
function acovia:item/arm_control_panel
