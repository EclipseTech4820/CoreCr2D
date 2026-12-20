extends Control
@onready var startButton: Button = get_node("MarginContainer/VBoxContainer/Button")
@onready var creditsButton: Button = get_node("MarginContainer/VBoxContainer/Button2")
@onready var settingsButton: Button = get_node("MarginContainer/VBoxContainer/Button3")
@onready var introVideo: VideoStreamPlayer = get_node("VideoStreamPlayer")
@onready var blackBG: ColorRect = get_node("ColorRect")
@onready var bgText: Label = get_node("ColorRect/Label")
@onready var menuMusic: AudioStreamPlayer = get_node("AudioStreamPlayer")
@onready var menuContainer: MarginContainer = get_node("MarginContainer")
@onready var menuBGTexture: TextureRect = get_node("TextureRect")
@onready var menuTitle: Label = get_node("Label")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startButton.pressed.connect(_toGame)
	creditsButton.pressed.connect(_openCredits)
	settingsButton.pressed.connect(_openSettings)
	await get_tree().create_timer(2.5).timeout
	bgText.visible = false
	await get_tree().create_timer(1.0).timeout
	introVideo.play()
	await introVideo.finished
	introVideo.visible = false
	await get_tree().create_timer(2.5).timeout
	menuBGTexture.visible = true
	menuMusic.play()
	create_tween().tween_property(blackBG, "color", Color.from_rgba8(0, 0, 0, 0), 5.0)
	await get_tree().create_timer(13.75).timeout
	blackBG.visible = false
	create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD).tween_property(menuContainer, "position", Vector2(250, 0), 1.0)
	create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD).tween_property(menuTitle, "position", Vector2(211, 50), 1.0)

func _toGame() -> void:
	get_tree().change_scene_to_file("res://scenes/cr.tscn")

func _openCredits() -> void:
	pass

func _openSettings() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
