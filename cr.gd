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
@onready var injectorL1Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/InjButton")
@onready var injectorL2Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/InjButton2")
@onready var injectorL3Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/InjButton3")
@onready var injectorL4Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/InjButton4")
@onready var injectorL1Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect")
@onready var injectorL2Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect2")
@onready var injectorL3Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect3")
@onready var injectorL4Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect4")
@onready var catalyzer1Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton")
@onready var catalyzer2Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton2")
@onready var catalyzer3Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton3")
@onready var catalyzer4Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect2/MarginContainer/VBoxContainer/HBoxContainer2/CatButton4")
@onready var coolant1Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/CoolantButton")
@onready var coolant2Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/CoolantButton2")
@onready var coolant3Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/CoolantButton3")
@onready var coolant4Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer/CoolantButton4")
@onready var coolant1Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect")
@onready var coolant2Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect2")
@onready var coolant3Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect3")
@onready var coolant4Switch: ColorRect = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/ColorRect/HBoxContainer3/ColorRect4")
@onready var relief1Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/HBoxContainer2/RVButton")
@onready var relief2Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/HBoxContainer2/RVButton2")
@onready var relief3Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/HBoxContainer2/RVButton3")
@onready var relief4Button: Button = get_node("MarginContainer3/HBoxContainer/ColorRect3/MarginContainer/VBoxContainer/HBoxContainer2/RVButton4")
@onready var intercomChime: AudioStreamPlayer = get_node("AudioStreamPlayer4")
@onready var intercomLogin: AudioStreamPlayer = get_node("AudioStreamPlayer5")
@onready var intercomStart: AudioStreamPlayer = get_node("AudioStreamPlayer6")
@onready var intercomStall: AudioStreamPlayer = get_node("AudioStreamPlayer7")
@onready var intercomMelt: AudioStreamPlayer = get_node("AudioStreamPlayer8")
@onready var intercomInterfere: AudioStreamPlayer = get_node("AudioStreamPlayer9")
@onready var intercomEFE: AudioStreamPlayer = get_node("AudioStreamPlayer10")
@onready var intercomWarning: AudioStreamPlayer = get_node("AudioStreamPlayer11")
@onready var soundExplode: AudioStreamPlayer = get_node("AudioStreamPlayer12")
@onready var alarmCold: AudioStreamPlayer = get_node("AlarmCold")
@onready var alarmStall: AudioStreamPlayer = get_node("AlarmStall")
@onready var alarmOverheat: AudioStreamPlayer = get_node("AlarmOverheat")
@onready var alarmCritical: AudioStreamPlayer = get_node("AlarmCritical")
@onready var alarmMeltdown: AudioStreamPlayer = get_node("AlarmMeltdown")
@onready var alarmMeltdown2: AudioStreamPlayer = get_node("AlarmMeltdown2")
@onready var alarmPressure: AudioStreamPlayer = get_node("AlarmPressure")
@onready var alarmPressure2: AudioStreamPlayer = get_node("AlarmPressure2")
@onready var musicStall: AudioStreamPlayer = get_node("Stall")
@onready var musicMeltdown: AudioStreamPlayer = get_node("Meltdown")
@onready var musicEFE: AudioStreamPlayer = get_node("EFE")
@onready var subtitleContainer: MarginContainer = get_node("SubtitleContainer")
@onready var subtitleLabel: Label = get_node("SubtitleContainer/Label")
@onready var warningContainer: MarginContainer = get_node("WarningContainer")
@onready var warningLabel: Label = get_node("WarningContainer/VBoxContainer/Label")
@onready var warningLabel2: Label = get_node("WarningContainer/VBoxContainer/Label2")
@onready var explodeColor: ColorRect = get_node("ExplodeColor")
@onready var screenTemp: ColorRect = get_node("MarginContainer/VBoxContainer/TempScreen")
@onready var screenPres: ColorRect = get_node("MarginContainer/VBoxContainer/PresScreen")
@onready var screenStab: ColorRect = get_node("MarginContainer/VBoxContainer/StabScreen")
@onready var screenEnergy: ColorRect = get_node("MarginContainer2/VBoxContainer/EnergyScreen")
@onready var screenFault: ColorRect = get_node("MarginContainer2/VBoxContainer/FaultScreen")
@onready var screenIdk: ColorRect = get_node("MarginContainer2/VBoxContainer/StatScreen")
@onready var fireParticles: CPUParticles2D = get_node("CPUParticles2D")
# random variables
var reactorStab = 100
var reactorEnergy = 0
var reactorOnline: bool = false
var timePassed: float = 0.0
var injectionLvl = 1
var catalyzersOn = 0
var coolantLvl = 0
var reliefValvesOn = 0
var reactorScrammed: bool = false
var reactorMelting: bool = false
var reactorDestroyVariant: bool = false
var reactorStalled: bool = false
var stallCountdown = 0
var stallCountdownStarted: bool = false
var stallTimePassed: float = 0.0

# Temperature Variables
var reactorTemp = 500
var tempStatus = 2
var lastTempStatus = -1
var haltReactorTemp: bool = false

# Pressure Variables
var reactorPres = 10
var presStatus = 2
var lastPresStatus = -1
var haltReactorPres: bool = false

func _process(delta: float) -> void:
	_process_temp(delta)
	_process_pres(delta)
	_process_stab(delta)
	_process_energy(delta)
	
	# God awful lever hovering code
	if injectorL1Button.disabled:
		injectorL1Switch.color = Color.from_rgba8(255, 0, 0, 255)
	elif injectorL1Button.is_hovered():
		injectorL1Switch.color = Color.from_rgba8(255, 0, 0, 100)
		print("hovertoe")
	elif not injectorL1Button.disabled:
		injectorL1Switch.color = Color.from_rgba8(255, 0, 0, 0)
		
	if injectorL2Button.disabled:
		injectorL2Switch.color = Color.from_rgba8(255, 0, 0, 255)
	elif injectorL2Button.is_hovered():
		injectorL2Switch.color = Color.from_rgba8(255, 0, 0, 100)
		print("hovertoe")
	elif not injectorL2Button.disabled:
		injectorL2Switch.color = Color.from_rgba8(255, 0, 0, 0)
	
	if injectorL3Button.disabled:
		injectorL3Switch.color = Color.from_rgba8(255, 0, 0, 255)
	elif injectorL3Button.is_hovered():
		injectorL3Switch.color = Color.from_rgba8(255, 0, 0, 100)
		print("hovertoe")
	elif not injectorL3Button.disabled:
		injectorL3Switch.color = Color.from_rgba8(255, 0, 0, 0)
	
	if injectorL4Button.disabled:
		injectorL4Switch.color = Color.from_rgba8(255, 0, 0, 255)
	elif injectorL4Button.is_hovered():
		injectorL4Switch.color = Color.from_rgba8(255, 0, 0, 100)
		print("hovertoe")
	elif not injectorL4Button.disabled:
		injectorL4Switch.color = Color.from_rgba8(255, 0, 0, 0)
	
	if coolant1Button.disabled:
		coolant1Switch.color = Color.from_rgba8(0, 0, 255, 255)
	elif coolant1Button.is_hovered():
		coolant1Switch.color = Color.from_rgba8(0, 0, 255, 100)
		print("hovertoe")
	elif not coolant1Button.disabled:
		coolant1Switch.color = Color.from_rgba8(0, 0, 255, 0)
	
	if coolant2Button.disabled:
		coolant2Switch.color = Color.from_rgba8(0, 0, 255, 255)
	elif coolant2Button.is_hovered():
		coolant2Switch.color = Color.from_rgba8(0, 0, 255, 100)
		print("hovertoe")
	elif not coolant2Button.disabled:
		coolant2Switch.color = Color.from_rgba8(0, 0, 255, 0)
	
	if coolant3Button.disabled:
		coolant3Switch.color = Color.from_rgba8(0, 0, 255, 255)
	elif coolant3Button.is_hovered():
		coolant3Switch.color = Color.from_rgba8(0, 0, 255, 100)
		print("hovertoe")
	elif not coolant3Button.disabled:
		coolant3Switch.color = Color.from_rgba8(0, 0, 255, 0)
	
	if coolant4Button.disabled:
		coolant4Switch.color = Color.from_rgba8(0, 0, 255, 255)
	elif coolant4Button.is_hovered():
		coolant4Switch.color = Color.from_rgba8(0, 0, 255, 100)
		print("hovertoe")
	elif not coolant4Button.disabled:
		coolant4Switch.color = Color.from_rgba8(0, 0, 255, 0)

# ################################################
# TEMP/PRES/STAB/ENERGY HANDLERS
# ################################################

# ----[ Temperature Handler ]----

func _process_temp(delta: float) -> void:
	if reactorOnline:
		haltReactorTemp = false
	
	if not haltReactorTemp:
		reactorTempText.text = "%d°Cr" % reactorTemp
		
		timePassed += delta
		if timePassed >= 1.0:
			timePassed -= 1.0
			
			# Button Controls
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
				
			if coolantLvl == 0:
				reactorTemp -= 0
			elif coolantLvl == 1:
				reactorTemp -= 2
			elif coolantLvl == 2:
				reactorTemp -= 4
			elif coolantLvl == 3:
				reactorTemp -= 8
				
			if reliefValvesOn == 1:
				reactorTemp -= 1
			elif reliefValvesOn == 2:
				reactorTemp -= 2
			elif reliefValvesOn == 3:
				reactorTemp -= 3
			elif reliefValvesOn == 4:
				reactorTemp -= 4
					
			# Temperature Statuses
			if reactorTemp < 0:
				tempStatus = 0
			elif reactorTemp < 100 and reactorTemp > 0:
				tempStatus = 1
			elif reactorTemp > 100 and reactorTemp < 500:
				tempStatus = 2
			elif reactorTemp > 500 and reactorTemp < 750:
				tempStatus = 3
			elif reactorTemp > 750 and reactorTemp < 1000:
				tempStatus = 4
			elif reactorTemp > 1000 and reactorTemp < 1400:
				tempStatus = 5
			elif reactorTemp > 1400:
				tempStatus = 6
			
			if tempStatus != lastTempStatus:
				lastTempStatus = tempStatus
				_applyTempStatus()

func _applyTempStatus() -> void:
	if tempStatus == 0:
		
		# Status Screen
		reactorTempStatText.text = "STALL"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 0, 255)
		
		# Alarms
		alarmStall.play()
		alarmCold.play()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 1:
		
		# Status Screen
		reactorTempStatText.text = "Cold"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 255, 255)
		
		# Alarms
		alarmStall.stop()
		alarmCold.play()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		musicStall.stop()
		
	elif tempStatus == 2:
		
		# Status Screen
		reactorTempStatText.text = "Stable"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 3:
		
		# Status Screen
		reactorTempStatText.text = "Acceptable"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(150, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 4:
		
		# Status Screen
		reactorTempStatText.text = "Overheat"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 5:
		
		# Status Screen
		reactorTempStatText.text = "Critical"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 150, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.play()
		alarmMeltdown.stop()
		
	elif tempStatus == 6:
		
		# Status Screen
		reactorTempStatText.text = "MELTDOWN"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 0, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.play()
		alarmMeltdown.play()

# ----[ Pressure Handler ]----

func _process_pres(delta: float) -> void:
	if reactorOnline:
		haltReactorPres = false
	
	if not haltReactorPres:
		reactorPresText.text = "%dPU" % reactorPres
		
		timePassed += delta
		if timePassed >= 1.0:
			timePassed -= 1.0
			
			# Button Controls
			if injectionLvl == 1:
				reactorPres += .3
			elif injectionLvl == 2:
				reactorPres += .6
			elif injectionLvl == 3:
				reactorPres += .9
			elif injectionLvl == 4:
				reactorPres += 1.2
				
			if catalyzersOn == 1:
				reactorPres += .1
			elif catalyzersOn == 2:
				reactorPres += .2
			elif catalyzersOn == 3:
				reactorPres += .3
			elif catalyzersOn == 4:
				reactorPres += .4
				
			if reliefValvesOn == 1:
				reactorPres -= .4
			elif reliefValvesOn == 2:
				reactorPres -= .8
			elif reliefValvesOn == 3:
				reactorPres -= 1.2
			elif reliefValvesOn == 4:
				reactorPres -= 2.4
					
			# Pressure Statuses
			if reactorPres < 2:
				presStatus = 0
			elif reactorPres > 2 and reactorTemp < 5:
				presStatus = 1
			elif reactorPres > 5 and reactorTemp < 10:
				presStatus = 2
			elif reactorPres > 10 and reactorTemp < 15:
				presStatus = 3
			elif reactorPres > 15 and reactorTemp < 20:
				presStatus = 4
			elif reactorPres > 20 and reactorTemp < 25:
				presStatus = 5
			elif reactorPres > 25:
				presStatus = 6
			
			if presStatus != lastPresStatus:
				lastPresStatus = presStatus
				_applyPresStatus()

func _applyPresStatus() -> void:
	if presStatus == 0:
		
		# Status Screen
		reactorTempStatText.text = "Crit. Low"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 0, 255)
		
		# Alarms
		alarmPressure.play()
		alarmPressure2.play()
		
	elif tempStatus == 1:
		
		# Status Screen
		reactorTempStatText.text = "Cold"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 255, 255)
		
		# Alarms
		alarmStall.stop()
		alarmCold.play()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		musicStall.stop()
		
	elif tempStatus == 2:
		
		# Status Screen
		reactorTempStatText.text = "Stable"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(0, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 3:
		
		# Status Screen
		reactorTempStatText.text = "Acceptable"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(150, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 4:
		
		# Status Screen
		reactorTempStatText.text = "Overheat"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 255, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.stop()
		alarmMeltdown.stop()
		
	elif tempStatus == 5:
		
		# Status Screen
		reactorTempStatText.text = "Critical"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 150, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.play()
		alarmMeltdown.stop()
		
	elif tempStatus == 6:
		
		# Status Screen
		reactorTempStatText.text = "MELTDOWN"
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 0, 0)
		
		# Alarms
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.play()
		alarmCritical.play()
		alarmMeltdown.play()

# ----[ Stability Handler ]----

func _process_stab(delta: float) -> void:
	pass

# ----[ Energy Handler ]----

func _process_energy(delta: float) -> void:
	pass


	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startupButton.pressed.connect(_startupcr)
	scramButton.pressed.connect(func():
		buttonPressSound3.play()
		_scramcr()
		)
	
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
			print("Catalyzers on: %d" % catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print("Catalyzers on: %d" % catalyzersOn)
		)
	catalyzer2Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print("Catalyzers on: %d" % catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print("Catalyzers on: %d" % catalyzersOn)
		)
	catalyzer3Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print("Catalyzers on: %d" % catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print("Catalyzers on: %d" % catalyzersOn)
		)
	catalyzer4Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			catalyzersOn += 1
			print("Catalyzers on: %d" % catalyzersOn)
		else:
			buttonPressSound2.play()
			catalyzersOn -= 1
			print("Catalyzers on: %d" % catalyzersOn)
		)
	
	coolant1Button.pressed.connect(func():
		buttonPressSound2.play()
		coolantLvl = 0
		coolant1Button.disabled = true
		coolant2Button.disabled = false
		coolant3Button.disabled = false
		coolant4Button.disabled = false
		)
	coolant2Button.pressed.connect(func():
		buttonPressSound2.play()
		coolantLvl = 1
		coolant1Button.disabled = false
		coolant2Button.disabled = true
		coolant3Button.disabled = false
		coolant4Button.disabled = false
		)
	coolant3Button.pressed.connect(func():
		buttonPressSound2.play()
		coolantLvl = 2
		coolant1Button.disabled = false
		coolant2Button.disabled = false
		coolant3Button.disabled = true
		coolant4Button.disabled = false
		)
	coolant4Button.pressed.connect(func():
		buttonPressSound2.play()
		coolantLvl = 3
		coolant1Button.disabled = false
		coolant2Button.disabled = false
		coolant3Button.disabled = false
		coolant4Button.disabled = true
		)
	
	relief1Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			reliefValvesOn += 1
			print("Relief Valves on: %d" % reliefValvesOn)
		else:
			buttonPressSound2.play()
			reliefValvesOn -= 1
			print("Relief Valves on: %d" % reliefValvesOn)
		)
	relief2Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			reliefValvesOn += 1
			print("Relief Valves on: %d" % reliefValvesOn)
		else:
			buttonPressSound2.play()
			reliefValvesOn -= 1
			print("Relief Valves on: %d" % reliefValvesOn)
		)
	relief3Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			reliefValvesOn += 1
			print("Relief Valves on: %d" % reliefValvesOn)
		else:
			buttonPressSound2.play()
			reliefValvesOn -= 1
			print("Relief Valves on: %d" % reliefValvesOn)
		)
	relief4Button.toggled.connect(func(is_on: bool):
		if is_on:
			buttonPressSound2.play()
			reliefValvesOn += 1
			print("Relief Valves on: %d" % reliefValvesOn)
		else:
			buttonPressSound2.play()
			reliefValvesOn -= 1
			print("Relief Valves on: %d" % reliefValvesOn)
		)
	
	faultText.text = "NONE"

func _startupcr() -> void:
	if not reactorOnline:
		buttonPressSound.play()
		startupButton.disabled = true
		await get_tree().create_timer(1.0).timeout
		subtitleContainer.visible = true
		subtitleLabel.text = "(Intercom Chime)"
		intercomChime.play()
		await get_tree().create_timer(1.0).timeout
		intercomStart.play()
		subtitleLabel.text = "Attention!"
		await get_tree().create_timer(1.0).timeout
		subtitleLabel.text = "The core cr startup sequence has been initiated!"
		_warning("!!!  ATTENTION  !!!", "CORE CR STARTUP SEQUENCE\nACTIVATED")
		await get_tree().create_timer(4.0).timeout
		subtitleLabel.text = "The system will attempt to start the core cr in T-..."
		await get_tree().create_timer(4.0).timeout
		subtitleLabel.text = "2 Seconds."
		await get_tree().create_timer(1.0).timeout
		subtitleContainer.visible = false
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
		coolant1Button.disabled = true

func _meltcr() -> void:
	if reactorOnline:
		reactorMelting = true
		reactorTempText.text = "%d+°Cr" % reactorTemp
		musicMeltdown.play()
		await get_tree().create_timer(3.0).timeout
		subtitleContainer.visible = true
		subtitleLabel.text = "(Intercom Chime)"
		intercomChime.play()
		await get_tree().create_timer(1.0).timeout
		intercomMelt.play()
		subtitleLabel.text = "Danger!"
		await get_tree().create_timer(0.9).timeout
		subtitleLabel.text = "Core cr temperature limit has been reached!"
		await get_tree().create_timer(3.1).timeout
		subtitleLabel.text = "SCRAM will be automatically attempted in T-..."
		await get_tree().create_timer(3.5).timeout
		subtitleLabel.text = "20 Seconds."
		await get_tree().create_timer(1.5).timeout
		subtitleContainer.visible = false
		scramButton.disabled = false
		_warning("!!!  ATTENTION  !!!", "CORE CR SCRAM SEQUENCE\nAVAILABLE")
		await get_tree().create_timer(16.5).timeout
		if not reactorScrammed and reactorMelting:
			if randi_range(0, 1) == 0:
				_warning("!!!  ATTENTION  !!!", "CORE CR SCRAM SUCCESSFUL")
				_scramcr()
				buttonPressSound3.play()
			else:
				reactorDestroyVariant = true
				alarmMeltdown2.play()
				_warning("!!!  DANGER  !!!", "CORE CR SCRAM FAILURE\nCORE CR FAILURE IMMINENT")
				screenTemp.rotation += 70
				screenPres.rotation += 70
				screenStab.rotation -= 70
				screenEnergy.rotation -= 70
				screenFault.rotation -= 70
				screenIdk.rotation += 70
				fireParticles.emitting = true
				await get_tree().create_timer(5.0).timeout
				create_tween().tween_property(screenTemp, "position:y", screenTemp.position.y + 600.0, 5.0)
				create_tween().tween_property(screenPres, "position:y", screenPres.position.y + 600.0, 5.0)
				create_tween().tween_property(screenStab, "position:y", screenStab.position.y + 600.0, 5.0)
				create_tween().tween_property(screenEnergy, "position:y", screenEnergy.position.y + 600.0, 5.0)
				create_tween().tween_property(screenFault, "position:y", screenFault.position.y + 600.0, 5.0)
				create_tween().tween_property(screenIdk, "position:y", screenIdk.position.y + 600.0, 5.0)
				await get_tree().create_timer(42.6).timeout
				alarmOverheat.stop()
				alarmCritical.stop()
				alarmMeltdown.stop()
				musicMeltdown.stop()
				explodeColor.visible = true
				soundExplode.play()
				await get_tree().create_timer(10.0).timeout
				_scramcr()
				
func _stallcr() -> void:
	if reactorOnline:
		musicStall.play()
		await get_tree().create_timer(3.0).timeout
		subtitleContainer.visible = true
		subtitleLabel.text = "(Intercom Chime)"
		intercomChime.play()
		await get_tree().create_timer(1.0).timeout
		intercomStall.play()
		subtitleLabel.text = "Warning!"
		await get_tree().create_timer(0.85).timeout
		subtitleLabel.text = "Core cr stall imminent!"
		await get_tree().create_timer(1.65).timeout
		subtitleLabel.text = "Reheat the core cr to normal temperatures immediately!"
		await get_tree().create_timer(3.25).timeout
		subtitleContainer.visible = false
		_warning("!!!  ATTENTION  !!!", "CORE CR STALL IMMINENT\nREHEAT CORE CR NOW")
		stallCountdownStarted = true
		await get_tree().create_timer(21.15).timeout
		if reactorTemp < 0 and stallCountdown == 21:
			reactorTempText.text = "%d+°Cr" % reactorTemp
			reactorStalled = true
			reactorImage.visible = false
			laserImage.visible = false
			_warning("!!!  ATTENTION  !!!", "CORE CR HAS STALLED")
			await get_tree().create_timer(8).timeout
			_scramcr()

func _warning(l1, l2) -> void:
	warningContainer.visible = true
	warningLabel.text = l1
	warningLabel2.text = l2
	intercomWarning.play()
	while intercomWarning.playing == true:
		await get_tree().create_timer(0.5).timeout
		warningLabel.text = ""
		await get_tree().create_timer(0.5).timeout
		warningLabel.text = l1
		
	if intercomWarning.playing == false:
		warningContainer.visible = false
	
func _scramcr() -> void:
	if reactorOnline:
		if reactorDestroyVariant == true:
			reactorDestroyVariant = false
			screenTemp.rotation -= 70
			screenPres.rotation -= 70
			screenStab.rotation += 70
			screenEnergy.rotation += 70
			screenFault.rotation += 70
			screenIdk.rotation -= 70
			create_tween().tween_property(screenTemp, "position:y", screenTemp.position.y - 600.0, 0.0)
			create_tween().tween_property(screenPres, "position:y", screenPres.position.y - 600.0, 0.0)
			create_tween().tween_property(screenStab, "position:y", screenStab.position.y - 600.0, 0.0)
			create_tween().tween_property(screenEnergy, "position:y", screenEnergy.position.y - 600.0, 0.0)
			create_tween().tween_property(screenFault, "position:y", screenFault.position.y - 600.0, 0.0)
			create_tween().tween_property(screenIdk, "position:y", screenIdk.position.y - 600.0, 0.0)
		fireParticles.emitting = false
		explodeColor.visible = false
		soundExplode.stop()
		reactorMelting = false
		reactorStalled = false
		scramButton.disabled = true
		reactorOnline = false
		reactorImage.visible = false
		laserImage.visible = false
		controlCover.visible = true
		stallCountdownStarted = false
		stallCountdown = 0
		injectorL1Button.disabled = true
		injectorL2Button.disabled = false
		injectorL3Button.disabled = false
		injectorL4Button.disabled = false
		injectionLvl = 1
		catalyzer1Button.button_pressed = false
		catalyzer2Button.button_pressed = false
		catalyzer3Button.button_pressed = false
		catalyzer4Button.button_pressed = false
		catalyzersOn = 0
		coolant1Button.disabled = true
		coolant2Button.disabled = false
		coolant3Button.disabled = false
		coolant4Button.disabled = false
		coolantLvl = 0
		relief1Button.button_pressed = false
		relief2Button.button_pressed = false
		relief3Button.button_pressed = false
		relief4Button.button_pressed = false
		reliefValvesOn = 0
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
		alarmStall.stop()
		alarmCold.stop()
		alarmOverheat.stop()
		alarmCritical.stop()
		alarmMeltdown.stop()
		reactorTempStatText.label_settings = reactorTempStatText.label_settings.duplicate()
		reactorTempStatText.label_settings.font_color = Color.from_rgba8(255, 255, 255)
		musicMeltdown.stop()
		musicStall.stop()
		alarmMeltdown2.stop()
