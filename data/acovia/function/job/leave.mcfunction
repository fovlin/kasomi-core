execute if entity @s[team=job_warrior] run team leave @s
execute if entity @s[team=job_miner] run team leave @s
execute if entity @s[team=job_farmer] run team leave @s
execute if entity @s[team=job_fisher] run team leave @s
execute if entity @s[team=job_builder] run team leave @s
execute if entity @s[team=job_redstone] run team leave @s
execute if entity @s[team=job_explorer] run team leave @s
execute if entity @s[team=job_trader] run team leave @s
execute if entity @s[team=job_alchemist] run team leave @s
tellraw @s [{"text":"已退出当前职业。","color":"yellow"}]
title @s actionbar [{"text":"已退出当前职业","color":"yellow"}]
playsound minecraft:entity.arrow.shoot master @s
