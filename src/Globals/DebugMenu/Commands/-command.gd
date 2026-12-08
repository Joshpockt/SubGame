@abstract
extends Node
class_name DebugCommand

@abstract
func get_keywords() -> Array[String]

@abstract
func get_help_text() -> String

@abstract
func get_verbose_help_text() -> String

@abstract
func execute(operands: Array[String] = [])
