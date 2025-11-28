extends Area2D

signal pickupravebangers

func _on_area_entered(area):
	pickupravebangers.emit()
	queue_free()
