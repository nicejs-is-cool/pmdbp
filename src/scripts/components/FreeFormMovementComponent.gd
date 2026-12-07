class_name FreeFormMovementComponent extends BaseMovementComponent

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	if Input.is_action_just_pressed("debug2"):
		gravity_enabled = !gravity_enabled
	# Add the gravity.
	if not actor.is_on_floor():
		if gravity_enabled: actor.velocity += actor.get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and actor.is_on_floor():
		actor.velocity.y = JUMP_VELOCITY
		actor.monster_id = 0

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := (actor.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if Input.is_action_just_pressed("debug1"):
		print("debug key")
		actor.play_animation(&"Idle")
	if direction:
		actor.velocity.x = direction.x * SPEED
		actor.velocity.z = direction.z * SPEED
		is_moving = true
		var playback: AnimationNodeStateMachinePlayback = actor.animation_tree.get("parameters/playback")
		if Input.is_action_just_pressed("debug1"):
			#var playback: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/playback")
			print("current node: ", playback.get_current_node())
			print("current anim: ", actor.animation_player.current_animation)
		#playback.start(&"MovementBlendSpace")
		actor.animation_tree.set("parameters/MovementBlendSpace/blend_position", input_dir)
	else:
		actor.velocity.x = move_toward(actor.velocity.x, 0, SPEED)
		actor.velocity.z = move_toward(actor.velocity.z, 0, SPEED)
		is_moving = false
	actor.move_and_slide()
