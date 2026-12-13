extends Node2D

signal fanfare_changed(fanfare:float, max_fanfare:float)

@onready var player = $".."
@onready var trick_bar = $"../Camera2D/Fanfare/TrickBar"

@export_category("Tricks")
@export var tricks = { "test" : 5 }

var max_fanfare: float = 100
var fanfare := max_fanfare
var decay: float = 0.1
var trick_multiplier: float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fanfare = max_fanfare


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("trick") and not player.is_on_floor():
		print("tricked")
		_change_fanfare(tricks["test"] * trick_multiplier)
	_change_fanfare(-decay)

func _change_fanfare(amount: float):
	fanfare = min(fanfare + amount, max_fanfare)
	fanfare = max(fanfare + amount, 0)
	fanfare_changed.emit(fanfare, max_fanfare)
	if fanfare >= max_fanfare:
		fanfare = 0
		decay += 0.05
		trick_multiplier += 0.1
