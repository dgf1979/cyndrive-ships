extends Node

const SONAR_PIP = preload("res://scenes/sonar_pip.tscn") 
@onready var player: BattleCharacter = $"../combatants/character"
var enemies_pinged: Dictionary[int, Node2D] = {}


func handle_sonar_collision(collider):
	if _is_enemy(collider):
		_handle_enemy_ping(collider)
		
		
#check if node is an enemy
func _is_enemy(node) -> bool:
	return node is BattleCharacter and node.has_node("team") \
	and node.get_node("team").is_enemy(player.get_node("team"))

		
# player sonar detected an enemy
func _handle_enemy_ping(enemy: BattleCharacter):
	var enemy_id = enemy.get_instance_id()
	if not enemies_pinged.has(enemy_id):
		var sonar_pip = _generate_sonar_pip(enemy)
		enemies_pinged.set(enemy_id, sonar_pip)
	else:
		enemies_pinged.get(enemy_id).blip()
		
		
#create pip instance on player and return the instance			
func _generate_sonar_pip(enemy: BattleCharacter) -> SonarPip:
	var pip = SONAR_PIP.instantiate()
	pip.init(player, enemy, enemy.get_node("team").color)
	player.add_child(pip)
	return pip

### Handle Signals

# removed pips for exploded enemies
func _on_enemy_tree_exiting(source: Node) -> void:
	print("sploded")
	var id = source.get_instance_id()
	if enemies_pinged.has(id):
		player.remove_child(enemies_pinged.get(id))
		enemies_pinged.erase(id)
