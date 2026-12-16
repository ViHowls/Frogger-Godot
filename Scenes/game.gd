extends Node2D

var carScene: PackedScene = preload("res://Scenes/car.tscn") #Store car scene as a variable.
var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	pass





func _on_finish_area_2d_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene") #Needed due to physics object in game
	
func change_scene():
	get_tree().change_scene_to_file("res://Scenes/title.tscn")


func _on_car_timer_timeout() -> void:
	var car = carScene.instantiate() as Area2D
	var posMarker = $CarStartPositions.get_children().pick_random() as Marker2D
	car.position = posMarker.position
	$Objects.add_child(car)
	car.connect("body_entered", go_to_title)
	
func go_to_title(_body):
	call_deferred("change_scene")
	
	


func _on_score_timer_timeout() -> void:
	score += 1
	$CanvasLayer/TimerLabel.text = "Time Elapsed: " + str(score)
