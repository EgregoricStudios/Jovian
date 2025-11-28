extends Area2D

signal pickupbeamsword

func _on_area_entered(area):
	pickupbeamsword.emit()
	queue_free()
