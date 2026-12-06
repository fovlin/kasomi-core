# inventory_changed 钩子：背包里任何控制面板（armed、remainder 或旧版本）
# 都在这里补回 armed 状态。
advancement revoke @s only acovia:item_hook/rearm_control_panel
item modify entity @s container.* acovia:rearm_control_panel
item modify entity @s weapon.* acovia:rearm_control_panel
