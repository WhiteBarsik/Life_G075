extends TileMapLayer

# Настройки поля
@export var width: int = 50
@export var height: int = 50
@export var update_speed: float = 0.2

var cells = {} # Здесь будем хранить живые клетки { Vector2i: true }
var timer: float = 0.0

func _ready():
	# Инициализация: создадим случайные клетки для теста
	for x in range(width):
		for y in range(height):
			if randf() > 0.8:
				cells[Vector2i(x, y)] = true
	render_cells()

func _process(delta):
	timer += delta
	if timer >= update_speed:
		timer = 0
		evolve()
		render_cells()

func evolve():
	var next_gen = {}
	
	# Проходим по всем клеткам, которые могут измениться
	# (это живые клетки и их соседи)
	var potential_cells = get_potential_cells()
	
	for pos in potential_cells:
		# --- ЧАСТЬ 2: ПОДСЧЕТ СОСЕДЕЙ ---
		var alive_neighbors = count_alive_neighbors(pos)
		
		# --- ЧАСТЬ 1: ПРИМЕНЕНИЕ ПРАВИЛ ---
		var is_alive = cells.has(pos)
		
		# Заглушка: сейчас клетка просто копируется (замените на правила)
		if is_alive:
			next_gen[pos] = true
			
	cells = next_gen

func count_alive_neighbors(pos: Vector2i) -> int:
	var count = 0
	# TODO: Напишите цикл, который проверяет 8 соседних клеток вокруг pos
	# Используйте cells.has(neighbor_pos), чтобы проверить, жива ли клетка
	return count

func get_potential_cells() -> Array:
	# Эта вспомогательная функция собирает все координаты, 
	# которые нужно проверить (живые + их соседи)
	var pool = {}
	for cell in cells:
		pool[cell] = true
		for dx in [-1, 0, 1]:
			for dy in [-1, 0, 1]:
				pool[cell + Vector2i(dx, dy)] = true
	return pool.keys()

func render_cells():
	clear()
	for cell in cells:
		# ID источника 0, координаты в атласе (0, 0)
		set_cell(cell, 0, Vector2i(0, 0))
