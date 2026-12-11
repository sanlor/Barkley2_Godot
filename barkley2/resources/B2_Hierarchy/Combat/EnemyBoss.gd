@icon("res://barkley2/assets/b2_original/images/merged/sMiniSwordbaneRed.png")
extends B2_EnemyCombatActor
class_name B2_EnemyBoss


func _look_at_player() -> void:
	if curr_input:
		if curr_input.x > 0:		ActorAnim.scale.x = -1
		else:						ActorAnim.scale.x = +1
	elif curr_aim:
		if curr_aim.x > 0:			ActorAnim.scale.x = -1
		else:						ActorAnim.scale.x = +1
	elif B2_CManager.o_hoopz:
		if global_position.direction_to( B2_CManager.o_hoopz.global_position ).x > 0:	ActorAnim.scale.x = -1
		else:																			ActorAnim.scale.x = +1
	else:
		ActorAnim.scale.x = +1

func get_aim_origin() -> Vector2: return global_position
