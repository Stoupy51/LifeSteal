
#> life_steal:v2.5.2/load/valid_dependencies
#
# @within	life_steal:v2.5.2/load/secondary
#			life_steal:v2.5.2/load/valid_dependencies 1t replace [ scheduled ]
#

# Waiting for a player to get the game version, but stop function if no player found
execute unless entity @p run return run schedule function life_steal:v2.5.2/load/valid_dependencies 1t replace
execute store result score #game_version life_steal.data run data get entity @p DataVersion

# Check if the game version is supported
scoreboard players set #mcload_error life_steal.data 0
execute unless score #game_version life_steal.data matches 5136.. run scoreboard players set #mcload_error life_steal.data 1

# Decode errors
execute if score #mcload_error life_steal.data matches 1 run tellraw @a {"text":"LifeSteal Error: This version is made for Minecraft 26.4+.","color":"red"}
execute if score #dependency_error life_steal.data matches 1 run tellraw @a {"text":"LifeSteal Error: Libraries are missing\nplease download the right LifeSteal datapack\nor download each of these libraries one by one:","color":"red"}
execute if score #dependency_error life_steal.data matches 1 unless score #common_signals.major load.status matches 0.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error life_steal.data matches 1 if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}
execute if score #dependency_error life_steal.data matches 1 if score #common_signals.major load.status matches 0 if score #common_signals.minor load.status matches 2 unless score #common_signals.patch load.status matches 3.. run tellraw @a {"text":"- [Common Signals (v0.2.3+)]","color":"gold","click_event":{"action":"open_url","url":"https://github.com/Stoupy51/CommonSignals"}}

# Load LifeSteal
execute if score #game_version life_steal.data matches 1.. if score #mcload_error life_steal.data matches 0 if score #dependency_error life_steal.data matches 0 run function life_steal:v2.5.2/load/confirm_load

