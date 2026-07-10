extends Node2D

@onready var label: Label = $Label

func _ready() -> void:
	Global.subject = "white"

func _process(delta: float) -> void:
	label.text = Global.subject

func _on_button_pressed() -> void:
	Global.subject = "white"

func _on_button_3_pressed() -> void:
	Global.subject = "swing"
