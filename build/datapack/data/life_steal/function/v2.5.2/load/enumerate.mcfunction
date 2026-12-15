
#> life_steal:v2.5.2/load/enumerate
#
# @within	#life_steal:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #life_steal.major load.status matches 2.. run scoreboard players set #life_steal.patch load.status 2
execute unless score #life_steal.major load.status matches 2.. run scoreboard players set #life_steal.minor load.status 5
execute unless score #life_steal.major load.status matches 2.. run scoreboard players set #life_steal.major load.status 2

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #life_steal.major load.status matches 2 unless score #life_steal.minor load.status matches 5.. run scoreboard players set #life_steal.patch load.status 2
execute if score #life_steal.major load.status matches 2 unless score #life_steal.minor load.status matches 5.. run scoreboard players set #life_steal.minor load.status 5

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #life_steal.major load.status matches 2 if score #life_steal.minor load.status matches 5 unless score #life_steal.patch load.status matches 2.. run scoreboard players set #life_steal.patch load.status 2

