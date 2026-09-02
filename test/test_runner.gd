#@tool
extends Button

## Simple test runner button
## Add this to a button node and it will run FileUtils tests when pressed

@export var test_script : Script

func _ready():
	text = "Run FileUtils Tests"
	pressed.connect(_on_pressed)

func _on_pressed():
	if not test_script: return
	
	var separator = "=".repeat(50)
	
	print("\n" + separator)
	print("RUNNING FILEUTILS TESTS")
	print(separator)
	
	test_script.run_all_tests()
	
	print(separator)
