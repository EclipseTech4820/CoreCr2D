extends Control
@onready var buttonPressSound: AudioStreamPlayer = get_node("AudioStreamPlayer")
@onready var buttonPressSound2: AudioStreamPlayer = get_node("AudioStreamPlayer2")
@onready var buttonPressSound3: AudioStreamPlayer = get_node("AudioStreamPlayer3")
@onready var startupVideo: VideoStreamPlayer = get_node("VideoStreamPlayer")
@onready var startupButton: Button = get_node("MarginContainer3/ColorRect/MarginContainer/VBoxContainer/StartButton")
@onready var scramButton: Button = get_node("MarginContainer3/ColorRect/MarginContainer/VBoxContainer/ScramButton")
@onready var reactorImage: TextureRect = get_node("Reactor")
@onready var laserImage: TextureRect = get_node("Laser")
@onready var controlCover: ColorRect = get_node("MarginContainer3/controlcover")
@onready var reactorTempText: Label = get_node("MarginContainer/VBoxContainer/TempScreen/Label2")
@onready var reactorTempStatText: Label = get_node("MarginContainer/VBoxContainer/TempScreen/Label3")
@onready var reactorPresText: Label = get_node("MarginContainer/VBoxContainer/PresScreen/Label2")
@onready var reactorPresStatText: Label = get_node("MarginContainer/VBoxContainer/PresScreen/Label3")
@onready var reactorStabText: Label = get_node("MarginContainer/VBoxContainer/StabScreen/Label2")
@onready var reactorStabStatText: Label = get_node("MarginContainer/VBoxContainer/StabScreen/Label3")
@onready var reactorEnergyText: Label = get_node("MarginContainer2/VBoxContainer/EnergyScreen/Label2")
@onready var reactorEnergyStatText: Label = get_node("MarginContainer2/VBoxContainer/EnergyScreen/Label3")
@onready var faultText: Label = get_node("MarginContainer2/VBoxContainer/FaultScreen/Label2")
@onready var faultText2: Label = get_node("MarginContainer2/VBoxContainer/FaultScreen/Label3")
@onready var statusText: Label = get_node("MarginContainer2/VBoxContainer/StatScreen/Label2")
@onready var injectorL1Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer/InjButton")
@onready var injectorL2Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer/InjButton2")
@onready var injectorL3Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer/InjButton3")
@onready var injectorL4Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer/InjButton4")
@onready var catalyzer1Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton")
@onready var catalyzer2Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton2")
@onready var catalyzer3Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton3")
@onready var catalyzer4Button: Button = get_node("MarginContainer3/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton4")
var reactorTemp = 500
var reactorPres = 10
var reactorStab = 100
var reactorEnergy = 0
var reactorOnline: bool = false
var timePassed: float = 0.0
var injectionLvl = 1
var catalyzersOn = 0

func _process(delta: float) -> void:
	if reactorOnline:
		reactorTempText.text = "%d°Cr" % reactorTemp
		reactorPresText.text = "%dPU" % reactorPres
		reactorStabText.text = "%d%%" % reactorStab
		reactorEnergyText.text = "%dMWh" % reactorEnergy
		
		timePassed += delta
		if timePassed >= 1.0:
			timePassed -= 1.0
			if injectionLvl == 1:
				reactorTemp += 3
			elif injectionLvl == 2:
				reactorTemp += 6
			elif injectionLvl == 3:
				reactorTemp += 9
			elif injectionLvl == 4:
				reactorTemp += 12
			
			if catalyzersOn == 1:
				reactorTemp += 3
			elif catalyzersOn == 2:
				reactorTemp += 6
			elif catalyzersOn == 3:
				reactorTemp += 9
			elif catalyzersOn == 4:
				reactorTemp += 12
		
		if reactorTemp < 100:
			reactorTempStatText.text = "Cold"
		elif reactorTemp > 100 and reactorTemp < 500:
			reactorTempStatText.text = "Stable"
		elif reactorTemp > 500 and reactorTemp < 750:
			reactorTempStatText.text = "Acceptable"
		elif reactorTemp > 750 and reactorTemp < 1000:
			reactorTempStatText.text = "Overheat"
		elif reactorTemp > 1000 and reactorTemp < 1400:
			reactorTempStatText.text = "Critical"
		elif reactorTemp > 1400:
			reactorTempStatText.text = "MELTDOWN"


	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startupButton.pressed.connect(_startupcr)
	scramButton.pressed.connect(_scramcr)
	injectorL1Button.pressed.connect(func():
		buttonPressSound2.play()
		injectionLvl = 1
		injectorL1Button.disabled = true
		injectorL2Button.disabled = false
		injectorL3Button.disabled = false
		injectorL4Button.disabled = false
		)
	injectorL2Button.pressed.connect(func():
		buttonPressSound2.play()
		injectionLvl = 2
		injectorL1Button.disabled = false
		injectorL2Button.disabled = true
		injectorL3Button.disabled = false
		injectorL4Button.disabled = false
		)
	injectorL3Button.pressed.connect(func():
		buttonPressSound2.play()
		injectionLvl = 3
		injectorL1Button.disabled = false
		injectorL2Button.disabled = false
		injectorL3Button.disabled = true
		injectorL4Button.disabled = false
		)
	injectorL4Button.pressed.connect(func():
		buttonPressSound2.play()
		injectionLvl = 4
		injectorL1Button.disabled = false
		injectorL2Button.disabled = false
		injectorL3Button.disabled = false
		injectorL4Button.disabled = true
		)
	
	catalyzer1Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print(catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print(catalyzersOn)
		)
	catalyzer2Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print(catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print(catalyzersOn)
		)
	catalyzer3Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print(catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print(catalyzersOn)
		)
	catalyzer4Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print(catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print(catalyzersOn)
		)
	
	faultText.text = "NONE"

func _startupcr() -> void:
	if not reactorOnline:
		buttonPressSound.play()
		startupButton.disabled = true
		await get_tree().create_timer(1.0).timeout
		startupVideo.visible = true
		startupVideo.play()
		await startupVideo.finished
		reactorOnline = true
		startupVideo.visible = false
		reactorImage.visible = true
		laserImage.visible = true
		controlCover.visible = false
		reactorTempStatText.text = "Stable"
		reactorPresStatText.text = "Stable"
		reactorStabStatText.text = "Optimal"
		reactorEnergyStatText.text = "No Power"
		faultText.text = "TURBINE"
		faultText2.text = "UNSYNC"
		injectorL1Button.disabled = true
		scramButton.disabled = false

func _scramcr() -> void:
	if reactorOnline:
		scramButton.disabled = true
		buttonPressSound3.play()
		reactorOnline = false
		reactorImage.visible = false
		laserImage.visible = false
		controlCover.visible = true
		injectorL1Button.disabled = false
		injectorL2Button.disabled = false
		injectorL3Button.disabled = false
		injectorL4Button.disabled = false
		injectionLvl = 1
		catalyzer1Button.button_pressed = false
		catalyzer2Button.button_pressed = false
		catalyzer3Button.button_pressed = false
		catalyzer4Button.button_pressed = false
		catalyzersOn = 0
		reactorTempStatText.text = "Offline"
		reactorPresStatText.text = "Offline"
		reactorStabStatText.text = "Offline"
		reactorEnergyStatText.text = "Offline"
		faultText.text = "NONE"
		faultText2.text = ""
		reactorTempText.text = "???°C"
		reactorPresText.text = "???PU"
		reactorStabText.text = "???%"
		reactorEnergyText.text = "???MWh"
		startupButton.disabled = false
		reactorTemp = 500
		reactorPres = 10
		reactorStab = 100
		reactorEnergy = 0
