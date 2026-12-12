extends Control
class_name Main

@export var money_label: Label
@export var demand_label: Label
@export var stock_label: Label
var amount :float = 1
func _ready() -> void:
	Global.main = self

@rpc("any_peer", "call_remote")
func UpdateUi(money:float,demand:float,stock:float):
	money_label.text = "Money: %s"%money
	demand_label.text = "Demand: %s"%demand
	stock_label.text = "Stock: %s"%stock


func _on_main_button_pressed() -> void:
	Global.SellStock.rpc_id(1,amount)
