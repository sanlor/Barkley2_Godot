@abstract
extends B2_AI
class_name B2_AI_Combat
## @deprecated: Use [B2_FSM_*] instead.

var is_disabled := false

## AI Action
func combat_action( _player_character : B2_CombatActor, _enemy_list : Array[B2_EnemyCombatActor] ) -> bool:
	push_warning("Invalid AI action")
	return false

func combat_cancel( _action : bool ) -> void:
	is_disabled = _action
