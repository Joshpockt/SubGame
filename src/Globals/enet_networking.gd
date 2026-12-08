extends Node


func create_server() -> Error:
	print("Creating Server...")
	var peer := ENetMultiplayerPeer.new()
	var error = peer.create_server(25565)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("Server creating successful!")
		return OK
	else:
		return error


func join_server(address: String) -> Error:
	print("Joining server \"%s\"..." % address)
	var peer := ENetMultiplayerPeer.new()
	var error = peer.create_client(address,25565)
	if error == OK:
		multiplayer.multiplayer_peer = peer
		print("Server joining successful!")
		return OK
	else:
		return error
