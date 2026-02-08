extends CharacterBody2D
class_name PacPlayer

@export var pac_scene: PacScene:
	set(value):
		pac_scene = value
		if value == null:
			printerr("Attention : Le Player n'a pas de Scene assignée !")

var movement_speed: float = 200.0
var movement_target_position: Vector2 = Vector2(60.0,180.0)

@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D

func _ready():
	# These values need to be adjusted for the actor's speed
	# and the navigation layout.
	navigation_agent.path_desired_distance = 4.0
	navigation_agent.target_desired_distance = 4.0

	# Make sure to not await during _ready.
	actor_setup.call_deferred()

func actor_setup():
	# Wait for the first physics frame so the NavigationServer can sync.
	await get_tree().physics_frame

	# Now that the navigation map is no longer empty, set the movement target.
	set_movement_target(movement_target_position)

func set_movement_target(movement_target: Vector2):
	navigation_agent.target_position = movement_target

func _physics_process(delta):
	if navigation_agent.is_navigation_finished():
		$AnimatedSprite2D.stop()
		return

	var current_agent_position: Vector2 = global_position
	var next_path_position: Vector2 = navigation_agent.get_next_path_position()

	velocity = current_agent_position.direction_to(next_path_position) * movement_speed
	_update_animation()
	move_and_slide()
	
func _update_animation():
	if velocity.length() > 0:
		$AnimatedSprite2D.animation = "walk"
		# See the note below about the following boolean assignment.
		$AnimatedSprite2D.flip_h = velocity.x < 0
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
		
func _process(_delta):
	update_character_scale()

func update_character_scale():
	# Exemple : On définit une échelle mini au fond et maxi devant
	var min_scale = 0.5
	var max_scale = 1.2
	var horizon_y = 200.0  # Le point le plus loin (haut)
	var foreground_y = 800.0 # Le point le plus proche (bas)

	# On calcule le ratio (0.0 à 1.0) basé sur la position Y
	var t = remap(global_position.y, horizon_y, foreground_y, 0.0, 1.0)
	t = clamp(t, 0.0, 1.0) # On évite que le perso devienne géant ou minuscule hors zone

	# On applique l'échelle
	var final_scale = lerp(min_scale, max_scale, t)
	scale = Vector2(final_scale, final_scale)
