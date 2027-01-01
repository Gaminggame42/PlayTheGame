extends ColorRect

var node : Node
@onready var CloseButton = $VBoxContainer/CloseButton
@onready var texture = $VBoxContainer/Icon/TextureRect
@export var select_sound : AudioStreamMP3

func set_texture(icon : Texture2D) -> void:
	texture.texture = icon

func _on_mouse_entered() -> void:
	CloseButton.show()
	var tween : Tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(1.3, 1.3), 0.2)
	SoundGlobal.jouer(select_sound, 0, randf_range(0.8, 1.2))
	

func _on_mouse_exited() -> void:
	CloseButton.hide()
	var tween : Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.0, 1.0), 0.1).set_ease(Tween.EASE_OUT)
	SoundGlobal.jouer(select_sound, 0, randf_range(0.8, 1.2)) 


func _on_close_button_pressed() -> void:
	node.queue_free()


func _on_icon_pressed() -> void:
	if node is Window:
		var tweeny : Tween = create_tween()
		tweeny.set_ease(Tween.EASE_OUT)
		tweeny.set_parallel(true)
		
		# Forcer les tailles d'origine en Vector2i (sécurité)
		var taille_origine : Vector2i = node.size
		var pos_origine : Vector2i = node.position
		
		# Convertir le calcul décimal (1.3) en entiers avec Vector2i()
		var taille_agrandie : Vector2i = Vector2i(Vector2(taille_origine) * 1.3)
		var pos_agrandie : Vector2i = pos_origine - ((taille_agrandie - taille_origine) / 2)
		
		node.grab_focus()
		# Étape 1 : Agrandissement
		tweeny.tween_property(node, "size", taille_agrandie, 0.2)
		tweeny.tween_property(node, "position", pos_agrandie, 0.2)
		
		# Étape 2 : Retour à la normale
		var tweeny_retour : Tween = create_tween()
		tweeny_retour.set_parallel(true)
		tweeny_retour.tween_property(node, "size", taille_origine, 0.1).set_delay(0.2)
		tweeny_retour.tween_property(node, "position", pos_origine, 0.1).set_delay(0.2)
