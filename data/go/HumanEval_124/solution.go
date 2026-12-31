package solution

// ValidDate validates a given date string and reports whether the date is
// valid.
//
// The date is valid if all of the following rules are satisfied:
//  1. The date string is not empty.
//  2. The number of days is not less than 1 or higher than 31 for months
//     1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
//     than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
//     higher than 29 for month 2.
//  3. The month is not less than 1 or higher than 12.
//  4. The date is in the format mm-dd-yyyy.
//
// For example:
//
//	ValidDate("03-11-2000") == true
//	ValidDate("15-01-2012") == false
//	ValidDate("04-0-2040") == false
//	ValidDate("06-04-2020") == true
//	ValidDate("06/04/2020") == false
func ValidDate(date string) bool {
	const layout = "mm-dd-yyyy"
	if len(date) != len(layout) {
		return false
	}
	for i := range len(layout) {
		if layout[i] == '-' {
			if date[i] != '-' {
				return false
			}
		} else if date[i] < '0' || date[i] > '9' {
			return false
		}
	}

	month := int(date[0]-'0')*10 + int(date[1]-'0')
	day := int(date[3]-'0')*10 + int(date[4]-'0')

	var maxDay int
	switch month {
	case 1, 3, 5, 7, 8, 10, 12:
		maxDay = 31
	case 4, 6, 9, 11:
		maxDay = 30
	case 2:
		maxDay = 29
	default:
		return false
	}
	return day >= 1 && day <= maxDay
}
