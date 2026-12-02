extends Control

var story = {
  "start": {
    "video":"res://placeholder.ogv",
    "choice_type":"choice",
    "choice_time":2,
    "choice_1":"Choice a",
    "send_1":"hello",
    "choice_2":"Choice b",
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
var last_node = "start"
var current_type = ""
var last_type = ""

var story_variables = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
  $VideoStreamPlayer.show()
  load_scene("start")

func load_scene(node_name: String):
  last_node = current_node
  current_node = node_name
  var data = story[node_name]
  last_type = current_type
  current_type = data["choice_type"]
  
  $VideoStreamPlayer.stream = load(data["video"])
  $VideoStreamPlayer.play()
  
  if current_type == "choice":
    $VBoxContainer.visible = false
    
    $VBoxContainer.modulate.a = 0.0
    $choiceTimer.wait_time = data["choice_time"]
    $choiceTimer.start()
    
    $VBoxContainer/Choice1.text = data["choice_1"]
    
    $VBoxContainer/Choice2.text = data["choice_2"] if data.has("choice_2") else ""
    $VBoxContainer/Choice2.visible = data.has("choice_2")
    $VBoxContainer/Choice3.text = data["choice_3"] if data.has("choice_3") else ""
    $VBoxContainer/Choice3.visible = data.has("choice_3")
    $VBoxContainer/Choice4.text = data["choice_4"] if data.has("choice_4") else ""
    $VBoxContainer/Choice4.visible = data.has("choice_4")
    
    if data.has("set_vars"):
      for k in data["set.vars"]:
        story_variables[k] = data["set_vars"][k]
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

func _on_video_stream_player_finished() -> void:
  if current_type == "choice":
    var next = story[current_node]["timeout"]
    load_scene(next)
  elif current_type == "end":
    get_tree().change_scene_to_file("res://menu.tscn")

func _on_choice_timer_timeout() -> void:
  $VBoxContainer.visible = true
  var tween = create_tween()
  tween.tween_property($VBoxContainer, "modulate:a", 1.0, 0.25)
