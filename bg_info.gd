extends Control

@export var popup_text: String = "欢迎来到新页面！"
@export var type_speed: float = 0.1
@export var popup_duration: float = 10
@onready var main_scene = preload("res://Start_UI/Start_UI.tscn")


@onready var popup_box: PanelContainer = $CanvasLayer/Popupbox
@onready var type_label: RichTextLabel = $CanvasLayer/Popupbox/TypeLabel

var _is_typing: bool = false

func _ready():

	if not type_label or not popup_box:
		print("错误：节点未找到，请检查节点名称和层级！")
		return
		
		
	type_label.visible_characters = 0
	popup_box.visible = true

	
	_is_typing = true
	await _play_typewriter()
	_is_typing = false

	
	if popup_duration > 0:
		await get_tree().create_timer(popup_duration).timeout
		popup_box.visible = false

func _play_typewriter():
	print("被调用了！")
	var text_length = type_label.text.length()
	if text_length == 0:
		print("警告！文本为空！")
		return
	for i in range(text_length):
		if not _is_typing:
			break
		type_label.visible_characters = i + 1
		await get_tree().create_timer(type_speed).timeout

func _input(event):
	if event is InputEventMouseButton and event.pressed and _is_typing:
		type_label.visible_characters = popup_text.length()
		_is_typing = false


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Start_UI/Start_UI.tscn")
	pass # Replace with function body.
