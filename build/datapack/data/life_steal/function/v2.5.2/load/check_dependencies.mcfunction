
#> life_steal:v2.5.2/load/check_dependencies
#
# @within	life_steal:v2.5.2/load/secondary
#

## Check if LifeSteal is loadable (dependencies)
scoreboard players set #dependency_error life_steal.data 0
execute if score #dependency_error life_steal.data matches 0 unless score #common_signals.major load.status matches 0.. run scoreboard players set #dependency_error life_steal.data 1
execute if score #dependency_error life_steal.data matches 0 if score #common_signals.major load.status matches 0 unless score #common_signals.minor load.status matches 2.. run scoreboard players set #dependency_error life_steal.data 1
execute if score #dependency_error life_steal.data matches 0 if score #common_signals.major load.status matches 0 if score #common_signals.minor load.status matches 2 unless score #common_signals.patch load.status matches 3.. run scoreboard players set #dependency_error life_steal.data 1

