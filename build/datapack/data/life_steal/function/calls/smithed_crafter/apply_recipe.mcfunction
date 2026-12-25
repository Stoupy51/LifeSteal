
#> life_steal:calls/smithed_crafter/apply_recipe
#
# @within	life_steal:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot life_steal:i/crafted_heart"}
#			life_steal:calls/smithed_crafter/shaped_recipes {"command":"loot replace block ~ ~ ~ container.16 loot life_steal:i/revive_beacon"}
#
# @args		command (string)
#

# Set the consume_tools flag
data modify storage smithed.crafter:input flags set value ["consume_tools"]

# Perform the loot command
$return run $(command)

