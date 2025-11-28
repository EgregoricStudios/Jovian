extends Area2D

signal pickupautomaticpistol

func _on_area_entered(area):
	pickupautomaticpistol.emit()
	queue_free()
