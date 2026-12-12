extends Control

var amount :float  = 1

func _on_demand_button_pressed() -> void:
	Global.ChangeDemand.rpc_id(1,amount)
