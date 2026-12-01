package main

import "core:fmt"
import "core:mem"

//
// NOTE(constraint): Can only parse grids of up to 52x52.
//

cageidx_to_str :: proc(i: int) -> string {
    if N >= 26 { return fmt.tprintf("'%c'", rune(i % 26) + (i >= 26 ? 'a' : 'A')) }
    return fmt.tprintf("'%c' or '%c'", rune(i) + 'A', rune(i % 26) + 'a')
}

rune_to_cageidx :: proc(r: rune) -> int {
	i := int(r & 31) - 1 // Get last 5 bits
	if N > 26 && r >= 'a' { i += 26 } // if 'a'..='z' and board is large enough, give distinct, otherwise be case insensitive.

	if i > N * N do fmt.panicf("Given character '%c' with grid with %d elements.", i, N * N)
	return i
}

/*
parse :: proc(cstr: string, a := context.allocator) -> (ret: []Cage, err: mem.Allocator_Error) {
	context.allocator = mem.nil_allocator()

	c: [N * N]Cage
	set_idx: bit_set[0..=52]
	grid_idx: int
	op_idx: int
	set_op_idx: bool
	for char in cstr {
		if grid_idx < N * N { // Parse cage boundaries

		switch char {
		case ' ', '|', '\t', '\n': continue
		case 'A'..='Z', 'a'..='z':
			cage := rune_to_cageidx(char)
			c[cage].area[grid_idx] = true
			set_idx += {cage}
			grid_idx  += 1
		case: fmt.panicf("Unexpected character '%c'.", char)
		}

		}
		else { // Parse cage operators

		switch char {
		case 'A'..='Z', 'a'..='z':
			if set_op_idx {
				fmt.panicf("Cage index duplicate. Attempt to overwrite cage index from '%d' (%s), to '%c'", op_idx, cageidx_to_str(op_idx), char)
			}
			op_idx = rune_to_cageidx(char)
			set_op_idx = true

		// NOTE: Cage target values are non-negative.
		case '0'..='9':
			if op_idx not_in set_idx {
				fmt.panicf("Attempt to set cage rule to non-existent cage, with index '%d' (%s).", op_idx, cageidx_to_str(op_idx))
			}
			t := &c[op_idx].target
			t^ = t^ * 10
			t^ = t^ + u8(char - '0')
		case '+': c[op_idx].sign = .Add
		case '-': c[op_idx].sign = .Sub
		case '*': c[op_idx].sign = .Mul
		case '/': c[op_idx].sign = .Div
		case '.': c[op_idx].sign = .Non
		case ' ', '|', '\t', '\n': continue
		case: fmt.panicf("Unexpected character '%c'.", char)
		}

		switch char {
		case '+', '-', '*', '/', '.':
			set_op_idx = false
			op_idx += 1
		}

		}
	}

	nidx := card(set_idx)
	ret = non_zero_make([]Cage, nidx, a) or_return
	copy(ret, c[:nidx])
	return
}
*/