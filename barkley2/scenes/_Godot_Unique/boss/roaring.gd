## A test boss character based on the very popular videogame character 'Doctor Eggman'.
extends B2_EnemyBoss
class_name B2_EnemyBoss_Roaring

@onready var trail_spawner: Timer = $ActorAnim/trail_spawner

var time 				:= 0.0
var sprite_wave 		:= 0.0
var can_look_at_player 	:= true # Allows the boss to keep looking at the player

func _ready() -> void:
	super()
	# Anim test
	#can_look_at_player = false
	cinema_playset("spr_roaringknight_idle")
	await get_tree().create_timer(3.0).timeout
	cinema_playset("spr_roaringknight_point_ol")
	await get_tree().create_timer(3.0).timeout
	cinema_playset("spr_roaringknight_point_ol", "", -10)
	await get_tree().create_timer(3.0).timeout
	#can_look_at_player = true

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
		STATE.NORMAL:
			if can_look_at_player: _look_at_player()
			#_normal_animation( delta )
			#flip_sprite( Vector2(-curr_aim.x, 0) )
			
			## Anim stuff
			last_movement_vector 	= movement_vector
			
			## Movement stuff
			var move := curr_input # Take the input from the keyboard / Gamepag and apply directly.
			velocity = ( walk_speed * delta ) * move
			
			velocity += external_velocity
			external_velocity = Vector2.ZERO # Reset Ext velocity
			apply_central_force( velocity / Engine.time_scale )
		_:
			pass # breakpoint ## TODO Set default states
		
	## Trail stuff, should always happen.
	time += 0.025
	sprite_wave = sin( time ) * 6.0
	_wave_sprite()
