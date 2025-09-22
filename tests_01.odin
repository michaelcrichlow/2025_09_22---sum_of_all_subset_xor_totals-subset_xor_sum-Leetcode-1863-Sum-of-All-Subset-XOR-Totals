/*
Leetcode 1863: Sum of All Subset XOR Totals
*/

package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(sum_of_all_subset_xor_totals({1, 3}))
    print(sum_of_all_subset_xor_totals({5, 1, 6}))
    print(sum_of_all_subset_xor_totals({3,4,5,6,7,8}))

    print(subset_xor_sum({1, 3}))
    print(subset_xor_sum({5, 1, 6}))
    print(subset_xor_sum({3,4,5,6,7,8}))
    
    // OUTPUT:
    // 6
    // 28
    // 480
}


sum_of_all_subset_xor_totals :: proc(l: []int) -> int {
    power_set := get_power_set(l[:])
    defer delete_power_set(power_set)

    total := 0

    for val in power_set {
        if len(val) > 1 {
            num := get_xor_total(val[:])
            total += num
        } else if len(val) == 1 {
            total += val[0]
        }
    }
    
    return total
}


get_xor_total :: proc(l: []int) -> int {
    total := l[0]

    for i in 1 ..< len(l) {
        total ~= l[i]
    }
    
    return total
}

// This is the final one -- use this one!
subset_xor_sum :: proc(nums: []int) -> int {
    result := 0
    for n in nums {
        result |= n
    }

    return result << uint(len(nums) - 1)
}
