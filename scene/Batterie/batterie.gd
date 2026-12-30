extends HBoxContainer

@onready var time = $TimerBatterie
@onready var progress = $ProgressBar

func _process(delta: float) -> void:
	progress.value = time.time_left * 100/time.wait_time
	
	
