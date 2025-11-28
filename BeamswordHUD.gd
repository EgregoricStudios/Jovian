extends Sprite2D

func _ready():
	hide()

func _on_beamsword_pickupbeamsword():
	show()

func _on_rave_bangers_pickupravebangers():
	hide()
