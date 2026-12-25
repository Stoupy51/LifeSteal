
#> life_steal:calls/common_signals/new_item
#
# @executed	as @e[type=item]
#
# @within	#common_signals:signals/on_new_item
#			life_steal:v2.5.3/load/confirm_load [ as @e[type=item] ]
#

execute if score HEARTS_NEVER_DESPAWN life_steal.data matches 1 if items entity @s contents *[custom_data~{life_steal:{}}] run data modify entity @s Age set value -32768s

