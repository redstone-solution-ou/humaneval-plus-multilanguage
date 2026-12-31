package solution

// SumProduct returns the sum and the product of all the integers in numbers.
// The sum of an empty slice is 0 and its product is 1.
//
// Examples:
//
//	SumProduct([]int{})           // returns 0, 1
//	SumProduct([]int{1, 2, 3, 4}) // returns 10, 24
func SumProduct(numbers []int) (sum, product int) {
	sum, product = 0, 1
	for _, n := range numbers {
		sum += n
		product *= n
	}
	return sum, product
}
