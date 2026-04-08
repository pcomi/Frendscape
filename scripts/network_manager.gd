extends Node

const DEFAULT_PORT = 7667
const MAX_CLIENTS = 1

@onready var text_label = $Title

func host_game():
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(DEFAULT_PORT, MAX_CLIENTS)
	if error != OK:
		print("Cannot host: ", error)
		return
	multiplayer.multiplayer_peer = peer
	print("Hosting on port ", DEFAULT_PORT)
	
	text_label.text = "Awaiting frend..."
	text_label.modulate = Color.CHARTREUSE

func _ready():
	multiplayer.peer_connected.connect(_on_peer_connected)
	
func _on_peer_connected(id: int):
	if multiplayer.is_server():
		load_game_scene.rpc()

func join_game():
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_client("127.0.0.1", DEFAULT_PORT)
	if error != OK:
		print("Cannot join: ", error)
		return
	multiplayer.multiplayer_peer = peer

@rpc("authority", "call_local", "reliable")
func load_game_scene():
	get_tree().change_scene_to_file("res://scenes/FirstLevel.tscn")
