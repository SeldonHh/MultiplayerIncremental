extends Control

var amount : float = 1

func _on_production_button_pressed() -> void:
	Global.ChangeStock.rpc_id(1,amount)
