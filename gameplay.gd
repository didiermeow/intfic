extends Control

var story = {
	"start": {
		"video":"res://placeholder.ogv",
		"choice_type":"choice",
		"choice_time":2,
		"choice_1":"Click here a",
		"send_1":"hello",
		"choice_2":"Click here b",
		"send_2":"yoyoyo",
		"timeout":"yoyoyo"
	},
	"hello": {
		"video":"res://placeholder.ogv",
		"choice_type":"choice",
		"choice_time":2,
		"choice_1":"Click here a",
		"send_1":"yoyoyo",
		"timeout":"yoyoyo"
	},
	"yoyoyo": {
		"video":"res://place2.ogv",
		"choice_type":"end",
		"endindex":1
	}
}

var current_node = "start"
var current_type = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	load_scene("start")

func load_scene(node_name: String):
	current_node = node_name
	var data = story[node_name]
	current_type = data["choice_type"]
	
	$VideoStreamPlayer.stream = load(data["video"])
	$VideoStreamPlayer.play()
	
	if current_type == "choice":
		$VBoxContainer.visible = true
		
		$VBoxContainer/Choice1.text = data["choice_1"]
		
		$VBoxContainer/Choice2.text = data["choice_2"] if data.has("choice_2") else ""
		$VBoxContainer/Choice2.visible = data.has("choice_2")
		$VBoxContainer/Choice3.text = data["choice_3"] if data.has("choice_3") else ""
		$VBoxContainer/Choice3.visible = data.has("choice_3")
		$VBoxContainer/Choice4.text = data["choice_4"] if data.has("choice_4") else ""
		$VBoxContainer/Choice4.visible = data.has("choice_4")
	elif current_type == "end":
		$VBoxContainer.visible = false

func _on_choice_1_pressed() -> void:
	var next = story[current_node]["send_1"]
	load_scene(next)

func _on_choice_2_pressed() -> void:
	var next = story[current_node]["send_2"]
	load_scene(next)

func _on_choice_3_pressed() -> void:
	var next = story[current_node]["send_3"]
	load_scene(next)

func _on_choice_4_pressed() -> void:
	var next = story[current_node]["send_4"]
	load_scene(next)
