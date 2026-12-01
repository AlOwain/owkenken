package main

@(private="file")
Cage :: struct {
	target: u8,
	area: [N * N]Cell,
}

AddCage :: struct { using Cage }
SubCage :: struct { using Cage }
DivCage :: struct { using Cage }
MulCage :: struct { using Cage }
NonCage :: struct { target: u8, x, y: int }

Cages :: struct {
	add: []AddCage,
	sub: []SubCage,
	div: []DivCage,
	mul: []MulCage,
	non: []NonCage,
}
