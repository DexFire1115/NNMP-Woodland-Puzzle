extends Node

func _init() -> void:
	var hasher := HashingContext.new()
	print(hash("1-2-30-4"))
	print(hash("1-2-4-30"))
	hasher.start(HashingContext.HASH_SHA256)
	hasher.update("1-2-30-4".to_ascii_buffer())
	print(hasher.finish().hex_encode())
	hasher.start(HashingContext.HASH_SHA256)
	hasher.update("1-2-4-30".to_ascii_buffer())
	print(hasher.finish().hex_encode())
	print("f613c07b822e483".hex_to_int() % 100)
	print("40937840bbd9a03".hex_to_int() % 100)
	print("6d81c5dacec8dd9".hex_to_int() % 100)
	print("d2f0064249be4c5".hex_to_int() % 100)
	
