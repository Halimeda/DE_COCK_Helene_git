class_name Background

extends CanvasLayer

@export var star_textures: Array[Texture2D] = []
@export var satellite_textures: Array[Texture2D] = []
@export var star_colors: Array[Color]
@export var satellite_colors: Array[Color]

@export var stars_count: int = 25
@export var satellites_count: int = 4

@onready var stars_container: Node2D = $stars
@onready var satellites_container: Node2D = $satellites

func _ready() -> void:
	var screen: Vector2 = get_viewport().get_visible_rect().size
	
	# Spawn Stars
	for i in range(stars_count):
		var star: Sprite2D = create_sprite(star_textures.pick_random(), star_colors.pick_random(), screen, 0.05, 0.8)
		animate_twinkle(star)
		animate_float(star, 5.0)

	# Spawn Satellites
	for i in range(satellites_count):
		var sat: Sprite2D = create_sprite(satellite_textures.pick_random(), satellite_colors.pick_random(), screen, 0.25, 0.8)
		animate_float(sat, 12.0)

func create_sprite(tex: Texture2D, tint: Color, screen: Vector2, min_s: float, max_s: float) -> Sprite2D:
	var sprite: Sprite2D = Sprite2D.new()
	sprite.texture = tex
	sprite.modulate = tint
	sprite.position = Vector2(randf_range(0, screen.x), randf_range(0, screen.y))
	sprite.scale = Vector2.ONE * randf_range(min_s, max_s)
	sprite.rotation = randf() * TAU
	add_child(sprite)
	return sprite

func animate_twinkle(star: Sprite2D) -> void:
	star.modulate.a = 0.85
	var base: Color = star.modulate
	var dim: Color = Color(base.r * 0.3, base.g * 0.3, base.b * 0.3, 0.5)
	var tween: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween.tween_interval(randf_range(2.5, 5.0))
	tween.tween_property(star, "modulate", dim, randf_range(1.5, 3.5))
	tween.tween_property(star, "modulate", base, randf_range(1.5, 3.5))

func animate_float(sprite: Sprite2D, distance: float) -> void:
	var start: Vector2 = sprite.position
	var star_offset: Vector2 = Vector2(randf_range(-distance, distance), randf_range(-distance, distance))
	var duration: float = randf_range(6.0, 12.0)
	var tween: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE)
	tween.tween_property(sprite, "position", start + star_offset, duration)
	tween.tween_property(sprite, "position", start, duration)
