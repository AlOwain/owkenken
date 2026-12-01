package main

State :: enum { Valid, Satisfiable, Unsatisfiable }

validate_non_zeroes :: proc(g: Grid) -> State {
	for i in g { if i == 0 { return State.Satisfiable } }
	return State.Valid
}

validate_orthogonal :: proc(g: Grid) -> State {
	// NOTE(optimization):
	// You could improve this by creating a bitset for each row/column
	// with the values used.
	for i in 0..<N {
		for j in i+1..<N {
			if g[xyi(i, i)] == g[xyi(i, j)] ||
				g[xyi(i, i)] == g[xyi(j, i)] { return .Unsatisfiable}
		}
	}

	return .Valid
}

validate_non :: proc(g: Grid, ncs: []NonCage) -> State {
	for nc in ncs {
		if g[xyi(nc.x, nc.y)] != nc.target { return .Unsatisfiable }
	}

	return .Valid
}

validate_add :: proc(g: Grid, acs: []AddCage) -> (s := State.Valid) {
	panic("TODO")
}
