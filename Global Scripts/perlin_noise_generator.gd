extends Node2D

## Vector2 variable used to determine the pixel grid size used in the noise generation.
@export var size : Vector2i
var minimum_size : Vector2i = Vector2i(64,64)

@onready var texture_rect : TextureRect = $ImageOutputCanvasLayer/TextureRect

## Generate 3 random RGB values for each tile of a given var screen_rect pixels.

## Create array/s for each pixel RGB value. for entry in array, write pixel to new texture(?)

func _ready():
	if !size:
		size.x = minimum_size.x
		size.y = minimum_size.y

func _on_generation():
	var image = Image.create(size.x,size.y,false,Image.FORMAT_RGBA8)
	var rng = RandomNumberGenerator.new()
	var color_array : Array = []
	
	for x in range(size.x):
		color_array.append([])
		color_array[x].resize(size.x)
		for y in range(size.y):
			color_array[x].append(Color.from_rgba8(rng.randi_range(0,255),rng.randi_range(0,255),rng.randi_range(0,255)))
	
	
	if image.is_empty():
		print("Error! Image failed to generate!")
		return
	
	else:
		var image_texture = ImageTexture.create_from_image(image)
		texture_rect.texture = image_texture
	
	#print(color_array)
