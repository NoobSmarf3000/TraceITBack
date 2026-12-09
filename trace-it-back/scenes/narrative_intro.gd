extends CanvasLayer

const FIRST_TIMELINE := "GAME_INTRO"
const NEXT_SCENE := "res://scenes/main_menu/main_menu.tscn"


func _ready() -> void:
	layer = 0
	SaveManager.push_story_variables(SaveManager.get_latest_save())

	await get_tree().process_frame
	if DialogueController.start_dialogue(FIRST_TIMELINE, true):
		await DialogueController.dialogue_finished

	get_tree().change_scene_to_file(NEXT_SCENE)
