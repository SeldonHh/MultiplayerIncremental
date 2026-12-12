extends Control

var is_demand : bool = false
@onready var demand_ui: Control = $DemandUI
@onready var stock_ui: Control = $StockUI

func _ready() -> void:
	set_multiplayer_authority(name.to_int())
	if !is_multiplayer_authority() : return
	print(name +" "+ str(is_demand))
	if !multiplayer.get_peers().size() > 1:
		is_demand = true
		demand_ui.show()
	else:
		stock_ui.show()
