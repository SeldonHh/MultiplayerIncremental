extends MultiplayerSpawner
@export var main: Main

@export var network_player : PackedScene
var test :bool = false
var player_nodes :Array[Control]

func _ready() -> void:
	multiplayer.peer_connected.connect(spawn_player)
	multiplayer.peer_disconnected.connect(destroy_player)

func spawn_player(id:int):
	if !multiplayer.is_server() : return
	var player : Node = network_player.instantiate()
	player.name = str(id)
	player_nodes.append(player)
	get_node(spawn_path).call_deferred("add_child",player)

func destroy_player(id:int):
	if !multiplayer.is_server():return
	for player in player_nodes:
		if player.name == str(id):
			player_nodes.erase(player)
			player.queue_free()
