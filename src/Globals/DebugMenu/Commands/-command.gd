@abstract
extends Node
class_name DebugCommand

func to_one_string(operands: Array[String]) -> String:
	var result := ""
	for operand in operands:
		result += operand
		result += " "
	return result


func get_wanted_operands() -> Array[DebugMenu.OperandType]:
	return []

@abstract
func get_keywords() -> Array[String]

@abstract
func get_help_text() -> String

@abstract
func get_verbose_help_text() -> String

@abstract
func execute(operands: Array[String] = [])
