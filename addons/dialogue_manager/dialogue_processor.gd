class_name DMDialogueProcessor extends RefCounted


## Override to modify the incoming raw string.
func _preprocess_line(raw_line: String) -> String:
	return raw_line


## Override to modify the outgoing dialogue line.
func _process_line(_line: DMCompiledLine) -> void:
	pass


## Override to highlight extra syntax in the dialogue editor. Called for each line as it is
## drawn; [param dialogue_index] is the offset where the spoken text starts. Add entries to
## [param colors] as character offset -> { color = Color }, the same way a SyntaxHighlighter does.
func _highlight_line(_text: String, _dialogue_index: int, _colors: Dictionary, _theme: DMThemeValues) -> void:
	pass


## Create the processor configured in the project settings (or the default one if none is set).
static func create_configured() -> DMDialogueProcessor:
	var processor_path: String = DMSettings.get_setting(DMSettings.DIALOGUE_PROCESSOR_PATH, "")
	return DMDialogueProcessor.new() if processor_path.is_empty() else load(processor_path).new()
