advancement revoke @s only acovia:item_hook/use_control_panel

tag @s add acovia_rearm
schedule function acovia:item/rearm_control_panel 1t
dialog show @s acovia:menu
