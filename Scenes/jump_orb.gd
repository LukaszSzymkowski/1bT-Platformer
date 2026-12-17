extends Node2D

const PlayerBody = preload("res://Scripts/character_body_2d.gd")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is PlayerBody:
		body.set_jump_orb(self)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is PlayerBody:
		body.clear_jump_orb(self)
