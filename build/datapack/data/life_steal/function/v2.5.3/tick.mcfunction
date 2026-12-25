
#> life_steal:v2.5.3/tick
#
# @within	life_steal:v2.5.3/load/tick_verification
#

# Check for USE_HALF_HEARTS configuration change
execute unless score USE_HALF_HEARTS life_steal.data = USE_HALF_HEARTS_PREV life_steal.data run function life_steal:config/half_hearts_changed

# Run player tick function for players that have died to handle death logic, then run it for all players to handle other logic.
execute as @a[sort=random,scores={life_steal.death=1..}] run function life_steal:player/tick
execute as @a[sort=random] run function life_steal:player/tick

