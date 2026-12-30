extends Control

var double_click := false
@onready var MysteryGame : String = "res://scene/app/MysteryGame/mystery_game.tscn"
@onready var DossierPhoto : String = "res://scene/app/DossierPhoto/photos.tscn"
@onready var Note : String = "res://scene/app/Notes/note.tscn"
@onready var ParcoursGame : String = "res://scene/app/ParcoursGame/parcours_game.tscn"

func _on_double_click_timeout() -> void:
	double_click = false


func _on_mystery_game_pressed() -> void:
	if double_click:
		Global.add_scene(MysteryGame)
		return
	double_click = true
	$DoubleClick.start()


func _on_dossier_photo_pressed() -> void:
	if double_click:
		Global.add_scene(DossierPhoto)
		return
	double_click = true
	$DoubleClick.start()


func _on_notes_pressed() -> void:
	if double_click:
		Global.add_scene(Note)
		return
	double_click = true
	$DoubleClick.start()


func _on_parcours_game_pressed() -> void:
	if double_click:
		Global.add_scene(ParcoursGame)
		return
	double_click = true
	$DoubleClick.start()
