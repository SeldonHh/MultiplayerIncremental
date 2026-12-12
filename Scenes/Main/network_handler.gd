extends Node

const IP_ADRESS : String = "localhost"
const PORT : int = 42069
const MAX_CLIENTS = 2
var peer: ENetMultiplayerPeer
@export var connect_to_server: Button

func start_server():
	peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT,MAX_CLIENTS)
	multiplayer.multiplayer_peer = peer

func start_client():
	peer = ENetMultiplayerPeer.new()
	peer.create_client(IP_ADRESS,PORT)
	multiplayer.multiplayer_peer = peer


func _on_client_pressed() -> void:
	start_client()
	connect_to_server.hide()

func _ready() -> void:
	if "server" in OS.get_cmdline_args():
		start_server()
