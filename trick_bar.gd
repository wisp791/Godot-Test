extends ProgressBar

@onready var trick_component = $"../../../TrickComponent"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	trick_component.fanfare_changed.connect(_on_fanfare_changed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_fanfare_changed(fanfare, max_fanfare):
	value = fanfare
	max_value = max_fanfare
