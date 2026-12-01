package main

import (
	"fmt"
	"os"
	"strings"
)

func part1(input string) int {
	lines := strings.Split(strings.TrimSpace(input), "\n")
	_ = lines
	// TODO: tvoje řešení
	return 0
}

func part2(input string) int {
	// TODO: tvoje řešení
	return 0
}

func main() {
	path := "input.txt"
	if len(os.Args) > 1 {
		path = os.Args[1]
	}
	data, err := os.ReadFile(path)
	if err != nil {
		fmt.Fprintln(os.Stderr, "nelze načíst vstup:", err)
		os.Exit(1)
	}
	input := string(data)

	fmt.Println("Part 1:", part1(input))
	fmt.Println("Part 2:", part2(input))
}
