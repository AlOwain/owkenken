package main

// Possible data structures:
// 	v = √n (value)
//
// How do you store the target and contiguous cages (maybe use the spare bits)
//	3[op]v[data] * n * n
//	v[data] * n * n, 3[op] * n * n
// max N = 9
N :: 3
Cell :: u8
Grid :: [N * N]Cell

import "core:fmt"

xyi :: proc(x, y: int) -> int { return (x * N) + y }

main :: proc() {
	g: Grid
	// cages := parse(`ABC ABD EED | a3+ b5+ c1. d5+ e4+`) or_else panic("Memory allocation failed.")

	fmt.println(validate_orthogonal(g))
}