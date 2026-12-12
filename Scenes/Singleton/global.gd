extends Node2D

var demand :float = 0
var stock : float = 0
var money : float = 0
var main: Main

var money_mult = 1
var demand_mult = 1
var stock_mult = 1

@rpc("any_peer", "call_remote", "reliable")
func ChangeDemand(amount :float):
	if !multiplayer.is_server():return
	demand += amount
	UpdateAllUi()

@rpc("any_peer", "call_remote", "reliable")
func ChangeStock(amount :float):
	if !multiplayer.is_server():return
	stock += amount
	UpdateAllUi()

@rpc("any_peer", "call_remote", "reliable")
func ChangeMoney(amount :float):
	if !multiplayer.is_server():return
	money += amount
	UpdateAllUi()

@rpc("any_peer", "call_remote", "reliable")
func SellStock(amount:int):
	if !multiplayer.is_server():return
	amount = min(amount,stock,demand)
	for i in range(amount):
		ChangeMoney(money_mult)
		ChangeStock(-1)
		ChangeDemand(-1)

func UpdateAllUi():
	for peer in multiplayer.get_peers():
		main.UpdateUi.rpc_id(peer,money,demand,stock)
