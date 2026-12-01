package main

import "testing"

// Sem vlož příklad ze zadání.
const example = ``

func TestPart1(t *testing.T) {
	want := 0 // očekávaný výsledek ze zadání
	if got := part1(example); got != want {
		t.Errorf("part1() = %d, want %d", got, want)
	}
}

func TestPart2(t *testing.T) {
	t.Skip("odemkni po vyřešení part 1")
	want := 0
	if got := part2(example); got != want {
		t.Errorf("part2() = %d, want %d", got, want)
	}
}
