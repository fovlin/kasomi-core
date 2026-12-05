# 隐藏菜单按钮 trigger 命令的聊天反馈
gamerule send_command_feedback false

scoreboard objectives add acovia_job trigger
scoreboard objectives add acovia_server trigger
scoreboard objectives add acovia_restore dummy

scoreboard players enable @a acovia_job
scoreboard players enable @a acovia_server

function acovia:cycle/clear_hook

function acovia:job/setup