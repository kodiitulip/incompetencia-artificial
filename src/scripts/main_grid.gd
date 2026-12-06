class_name MainGrid
extends TileMapLayer

const OBSTACLE: int = 0

static var tilemap: MainGrid
static var grid: AStarGrid2D

func _enter_tree() -> void:
	grid = _set_up_astar_grid()
	tilemap = self


static func find_path(start: Vector2, end: Vector2) -> PackedVector2Array:
	var _start: Vector2i = tilemap.local_to_map(start)
	var _end: Vector2i = tilemap.local_to_map(end)
	return grid.get_point_path(_start, _end, true)


func _set_up_astar_grid() -> AStarGrid2D:
	var g := AStarGrid2D.new()
	g.region = get_used_rect()
	g.cell_size = tile_set.tile_size
	g.offset = g.cell_size * 0.5
	g.default_compute_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	g.default_estimate_heuristic = AStarGrid2D.HEURISTIC_MANHATTAN
	g.update()
	
	for i in range(g.region.position.x, g.region.end.x):
		for j in range(g.region.position.y, g.region.end.y):
			var pos := Vector2(i, j)
			if get_cell_source_id(pos) == OBSTACLE:
				g.set_point_solid(pos)
	return g
