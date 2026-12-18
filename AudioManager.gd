extends Node

@onready var music = $Music
@onready var sfx = $SFX

func play_sfx(stream: AudioStream):
		sfx.stream = stream
		sfx.play()
