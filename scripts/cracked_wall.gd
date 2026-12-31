extends StaticBody3D

@export var chunk_count: int = 8
@export var break_impulse: float = 6.5

@onready var slab: MeshInstance3D = $Slab
@onready var seam: MeshInstance3D = $CrackSeam
@onready var collision: CollisionShape3D = $Collision

var broken: bool = false

func hit_by_strike(hit_dir: Vector3) -> void:
	if broken:
		return
		broken = true
		collision.disabled = true
		slab.visible = false
		seam.visible = false
		spawn_rubble(hit_dir)
		GameState.post_message("Cracked mortar shattered!")
		await get_tree().create_timer(4.0).timeout
		queue_free()
		
		func spawn_rubble(hit_dir: Vector3) -> void:
			var mat := slab.material_override
			for i in range(chunk_count):
				var chunk := RigidBody3D.new()
				chunk.mass = 4.0
				var mesh_inst := MeshInstance3D.new()
				var box := BoxMesh.new()
				box.size = Vector3(
					randf_range(0.35, 0.75),
					randf_range(0.35, 0.7),
					randf_range(0.25, 0.45)
					)
					mesh_inst.mesh = box
					mesh_inst.material_override = match var col := CollisionShape3D.new()
					var shape := BoxShape3D.new()
					shape.size = box.size
					col.shape = shape
					chunk.add_child(mesh_inst)
					chunk.add_child(col)
					get_parent().add_child(chunk)
					chunk.global_position = global_position + Vector3(
						randf_range(-1.0, 1.0),
						randf_range(0.4, 2.6),
						randf_range(-0.2, 0.2)
						)
						var push := (hit_dir + Vector3(randf_range(-0.5, 0.5), randf_range(0.1, 0.6), randf_range(-0.5, 0.5))).normalized()
						chunk.apply_central_impulse(push * break_impulse * chunk.mass)
						
						var cleanup_timer := get_tree().create_timer(3.8)
						cleanup_timer.timeout.connect(chunk.queue_free)
						
						func interact(_player: Node) -> void:
							GameState.post_message("Needs [1] Strike to shatter")
							
							func is_broken() -> bool:
								return broken
								extends StaticBody3D
								
								@export var chunk_count: int = 8
								@export var break_impulse: float = 6.5
								
								@onready var slab: MeshInstance3D = $Slab
								@onready var seam: MeshInstance3D = $CrackSeam
								@onready var collision: CollisionShape3D = $Collision
								
								var broken: bool = false
								
								func hit_by_strike(hit_dir: Vector3) -> void:
									if broken:
										return
										broken = true
										collision.disabled = true
										slab.visible = false
										seam.visible = false
										spawn_rubble(hit_dir)
										GameState.post_message("Cracked mortar shattered!")
										await get_tree().create_timer(4.0).timeout
										queue_free()
										
										func spawn_rubble(hit_dir: Vector3) -> void:
											var mat := slab.material_override
											for i in range(chunk_count):
												var chunk := RigidBody3D.new()
												chunk.mass = 4.0
												var mesh_inst := MeshInstance3D.new()
												var box := BoxMesh.new()
												box.size = Vector3(
													randf_range(0.35, 0.75),
													randf_range(0.35, 0.7),
													randf_range(0.25, 0.45)
													)
													mesh_inst.mesh = box
													mesh_inst.material_override = match var col := CollisionShape3D.new()
													var shape := BoxShape3D.new()
													shape.size = box.size
													col.shape = shape
													chunk.add_child(mesh_inst)
													chunk.add_child(col)
													get_parent().add_child(chunk)
													chunk.global_position = global_position + Vector3(
														randf_range(-1.0, 1.0),
														randf_range(0.4, 2.6),
														randf_range(-0.2, 0.2)
														)
														var push := (hit_dir + Vector3(randf_range(-0.5, 0.5), randf_range(0.1, 0.6), randf_range(-0.5, 0.5))).normalized()
														chunk.apply_central_impulse(push * break_impulse * chunk.mass)
														
														var cleanup_timer := get_tree().create_timer(3.8)
														cleanup_timer.timeout.connect(chunk.queue_free)
														
														func interact(_player: Node) -> void:
															GameState.post_message("Needs [1] Strike to shatter")
															
															func is_broken() -> bool:
																return broken
													)
												)
					)
				)
