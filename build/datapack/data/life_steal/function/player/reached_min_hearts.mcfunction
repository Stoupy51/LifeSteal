
#> life_steal:player/reached_min_hearts
#
# @executed	as @a[sort=random,scores={life_steal.death=1..}]
#
# @within	life_steal:player/on_death
#

# If died from a player but not BAN_REACHING_MIN_HEARTS configuration, do not reward the killer
execute if score #by_player life_steal.data matches 1 unless score BAN_REACHING_MIN_HEARTS life_steal.data matches 1 run scoreboard players remove @a[scores={life_steal.kill=1..}] life_steal.kill 1

# Make sure player does not have less than minimum hearts
execute if score @s life_steal.hearts < #real_min_hearts life_steal.data run scoreboard players operation @s life_steal.hearts = #real_min_hearts life_steal.data
execute if score @s life_steal.hearts matches ..0 run scoreboard players set @s life_steal.hearts 1
function life_steal:player/update_health

# If not BAN_REACHING_MIN_HEARTS configuration, stop here
execute unless score BAN_REACHING_MIN_HEARTS life_steal.data matches 1 run return 1

# Get player username for macro
tag @e[type=item] add life_steal.temp
execute at @s run loot spawn ~ ~ ~ loot life_steal:player_head
data modify storage life_steal:main player set from entity @n[type=item,tag=!life_steal.temp] Item.components."minecraft:profile".name
kill @e[type=item,tag=!life_steal.temp]
tag @e[type=item,tag=life_steal.temp] remove life_steal.temp

# If SPECTATOR_INSTEAD is enabled, move to spectator, add to banned list, and announce
execute if score SPECTATOR_INSTEAD life_steal.data matches 1 run gamemode spectator @s
execute if score SPECTATOR_INSTEAD life_steal.data matches 1 unless data storage life_steal:main banned_players run data modify storage life_steal:main banned_players set value {}
execute if score SPECTATOR_INSTEAD life_steal.data matches 1 run function life_steal:player/add_to_banned_list with storage life_steal:main
execute if score SPECTATOR_INSTEAD life_steal.data matches 1 run return run tellraw @a [{"selector":"@s","color":"red"},{"text":" reached minimum hearts and was moved to spectator mode!"}]

# Ban macro
scoreboard players set #banned life_steal.data 0
function life_steal:player/ban_macro with storage life_steal:main

# If banned player is still in the world, make him spectator and send an error message (function permission issue)
execute if score #banned life_steal.data matches 0 run gamemode spectator @s
execute if score #banned life_steal.data matches 0 run tellraw @a [{"text":"[LifeStealFR] ERROR: Could not ban player '","color":"red"},{"selector":"@s"},{"text":"'. Set 'function-permission-level' to 3 in server.properties!"}]

