# consume_item 钩子：只打开菜单；use_remainder 会返还未 armed 的副本。
advancement revoke @s only acovia:item_hook/use_control_panel
dialog show @s acovia:menu
