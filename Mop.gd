extends Area2D

signal pickupmop

func _on_area_entered(area):
	pickupmop.emit()
	queue_free()
