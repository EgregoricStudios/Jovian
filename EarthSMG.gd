extends Area2D

signal pickupearthsmg

func _on_area_entered(area):
	pickupearthsmg.emit()
	queue_free()
