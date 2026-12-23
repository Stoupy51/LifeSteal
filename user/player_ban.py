
# ruff: noqa: E501
# Imports
from beet import Context
from stewbeet import write_function


# Setup function that runs when a player reaches minimum hearts
def setup_reached_min_hearts(ctx: Context) -> None:
	ns: str = ctx.project_id

	write_function(f"{ns}:player/reached_min_hearts", f"""
# If died from a player but not BAN_REACHING_MIN_HEARTS configuration, do not reward the killer
execute if score #by_player {ns}.data matches 1 unless score BAN_REACHING_MIN_HEARTS {ns}.data matches 1 run scoreboard players remove @a[scores={{{ns}.kill=1..}}] {ns}.kill 1

# Make sure player does not have less than minimum hearts
execute if score @s {ns}.hearts < #real_min_hearts {ns}.data run scoreboard players operation @s {ns}.hearts = #real_min_hearts {ns}.data
execute if score @s {ns}.hearts matches ..0 run scoreboard players set @s {ns}.hearts 1
function {ns}:player/update_health

# If not BAN_REACHING_MIN_HEARTS configuration, stop here
execute unless score BAN_REACHING_MIN_HEARTS {ns}.data matches 1 run return 1

# Get player username for macro
tag @e[type=item] add {ns}.temp
execute at @s run loot spawn ~ ~ ~ loot {ns}:player_head
data modify storage {ns}:main player set from entity @n[type=item,tag=!{ns}.temp] Item.components."minecraft:profile".name
kill @e[type=item,tag=!{ns}.temp]
tag @e[type=item,tag={ns}.temp] remove {ns}.temp

# If SPECTATOR_INSTEAD is enabled, move to spectator, add to banned list, and announce
execute if score SPECTATOR_INSTEAD {ns}.data matches 1 run gamemode spectator @s
execute if score SPECTATOR_INSTEAD {ns}.data matches 1 unless data storage {ns}:main banned_players run data modify storage {ns}:main banned_players set value {{}}
execute if score SPECTATOR_INSTEAD {ns}.data matches 1 run function {ns}:player/add_to_banned_list with storage {ns}:main
execute if score SPECTATOR_INSTEAD {ns}.data matches 1 run return run tellraw @a [{{"selector":"@s","color":"red"}},{{"text":" reached minimum hearts and was moved to spectator mode!"}}]

# Ban macro
scoreboard players set #banned {ns}.data 0
function {ns}:player/ban_macro with storage {ns}:main

# If banned player is still in the world, make him spectator and send an error message (function permission issue)
execute if score #banned {ns}.data matches 0 run gamemode spectator @s
execute if score #banned {ns}.data matches 0 run tellraw @a [{{"text":"[LifeStealFR] ERROR: Could not ban player '","color":"red"}},{{"selector":"@s"}},{{"text":"'. Set 'function-permission-level' to 3 in server.properties!"}}]
""")

	write_function(f"{ns}:player/ban_macro", f"""
# Ban player (isolated to prevent crashes if permission denied)
execute store success score #banned {ns}.data run function {ns}:player/ban_player with storage {ns}:main
$execute if score #banned {ns}.data matches 1 run tellraw @a {{"text":"Player '$(player)' just got banned for reaching minimum hearts!","color":"red"}}

# Add player name to banned list, where the revive beacon also looks for a player left in spectator mode
execute unless data storage {ns}:main banned_players run data modify storage {ns}:main banned_players set value {{}}
function {ns}:player/add_to_banned_list with storage {ns}:main
""")

	# Separate function for ban command (isolated to prevent crashes if permission denied)
	write_function(f"{ns}:player/ban_player", "$return run ban $(player) You reached the minimum hearts!")

	# Helper function to add player to banned list
	write_function(f"{ns}:player/add_to_banned_list",f"$data modify storage {ns}:main banned_players.$(player) set value true")

