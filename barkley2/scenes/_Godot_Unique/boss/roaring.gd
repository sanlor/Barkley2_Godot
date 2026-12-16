extends B2_EnemyBoss

@onready var trail_spawner: Timer = $ActorAnim/trail_spawner

var time 			:= 0.0
var sprite_wave 	:= 0.0

func _ready() -> void:
	super()
	# Anim test
	cinema_playset("spr_roaringknight_idle")
	await get_tree().create_timer(3.0).timeout
	cinema_playset("spr_roaringknight_point_ol")
	await get_tree().create_timer(3.0).timeout
	cinema_playset("spr_roaringknight_point_ol", "", -10)
	await get_tree().create_timer(3.0).timeout
	await set_played

func _before_death() -> void:
	trail_spawner.queue_free()
	
# Bob the sprite up and down
func _wave_sprite() -> void:
	ActorAnim.offset.y = -ActorAnim.animation_data.get( ActorAnim.animation, Vector2(0,0) ).y + sprite_wave
	
func _physics_process( delta: float ) -> void:
	if Engine.is_editor_hint():	return
		
	## Makers the AI think.
	if actor_ai: actor_ai.step()
		
	match curr_STATE:
		STATE.NORMAL:			_look_at_player()
		_:						pass # breakpoint ## TODO Set default states
		
	## Anim stuff
	last_movement_vector 	= movement_vector
	
	## Movement stuff
	var move := curr_input # Take the input from the keyboard / Gamepag and apply directly.
	velocity = ( walk_speed * delta ) * move
	
	velocity += external_velocity
	external_velocity = Vector2.ZERO # Reset Ext velocity
	apply_central_force( velocity / Engine.time_scale )
	
	## Trail stuff
	time += 0.025
	sprite_wave = sin( time ) * 6.0
	_wave_sprite()
