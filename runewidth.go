package runewidth

// Heuristically determine the width of an emoji
func emojiWidth(e string, ea bool) int {
	runes := []rune(e)
	if ea || !inTables(runes[0], ambiguous, neutral) || inTables(runes[0], doublewidth) {
		return 2
	}

	if len(runes) == 1 {
		return 1
	}

	for _, r := range runes[1:] {
		switch r {
		case 0xFE0F:
			return 2
		case 0xFE0E:
			return 1
		}
	}

	// [0x1f1e6, 0x1f1e8]: both neutral, no variation selector-16, yet doublewidth
	return 2
}
