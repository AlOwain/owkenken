package main

State :: enum { Valid, Satisfiable, Unsatisfiable }

validate_orthogonal :: proc(g: Grid) -> (s := State.Valid) {
	// NOTE(optimization):
	// You could improve this by creating a bitset for each row/column
	// with the values used.
	for i in 0..<N {
		if g[xyi(i, i)] == 0 { s = .Satisfiable; continue }

		for j in i+1..<N {
			if g[xyi(i, j)] == 0 { s = .Satisfiable }
			else if g[xyi(i, i)] == g[xyi(i, j)] { return .Unsatisfiable}

			if g[xyi(j, i)] == 0 { s = .Satisfiable }
			else if g[xyi(i, i)] == g[xyi(j, i)] { return .Unsatisfiable}
		}
	}

	return
}

validate_non :: proc(g: Grid, ncs: []NonCage) -> (s := State.Valid) {
	for nc in ncs {
		if g[xyi(nc.x, nc.y)] == 0 { s = .Satisfiable; continue }
		if g[xyi(nc.x, nc.y)] != nc.target { return .Unsatisfiable }
	}

	return .Valid
}

validate_add :: proc(g: Grid, acs: []AddCage) -> (s := State.Valid) {
	panic("TODO")
}
