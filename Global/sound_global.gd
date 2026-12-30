extends AudioStreamPlayer

var _playback: AudioStreamPlaybackPolyphonic


func _ready() -> void:
	play()
	_playback = get_stream_playback()


## Joue un son par-dessus les autres et retourne son ID.
func jouer(son: AudioStream, volume: float = 0.0, pitch: float = 1.0) -> int:
	if son == null:
		return AudioStreamPlaybackPolyphonic.INVALID_ID

	if not playing:
		play()
		_playback = get_stream_playback()

	var id := _playback.play_stream(son, 0.0, volume, pitch)
	return id


## Arrête un son précis (utile pour les sons en boucle).
func arreter(id: int) -> void:
	if playing and id != AudioStreamPlaybackPolyphonic.INVALID_ID:
		_playback.stop_stream(id)


## Arrête tous les sons.
func arreter_tout() -> void:
	stop()
