package main

import "core:mem"

/*
Create a graph of possible solutions (should be sorted by how likely to be fruitful)
	How could you record the graph:
		- Array of Grids
		- Delta of changes (complicated, performant)
Get first item from the queue
Construct a domain of possible moves
	Sort them?
Loop through them
Return first valid
*/
solve :: proc(c: []Cages) -> (g: Grid, err: mem.Allocator_Error) {
	tree := make([dynamic]Grid, 0, N * N * N) or_return

	return Grid{}, nil
}