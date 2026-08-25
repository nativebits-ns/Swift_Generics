import Foundation

// 6.1 Array Contains via where Clause
func containsElement<T>(_ array: [T], element: T) -> Bool where T: Equatable {
    for item in array {
        if item == element { return true }
    }
    return false
}

print(containsElement(["Red", "Green", "Blue"], element: "Green")) // Output: true



// 6.2 Binary Search via where Clause
func binarySearch<T>(_ array: [T], target: T) -> Int? where T: Comparable {
    var lower = 0
    var upper = array.count - 1
    
    while lower <= upper {
        let mid = lower + (upper - lower) / 2
        if array[mid] == target {
            return mid
        } else if array[mid] < target {
            lower = mid + 1
        } else {
            upper = mid - 1
        }
    }
    return nil
}

print(binarySearch([2, 5, 8, 12, 16, 23], target: 12) ?? -1) // Output: 3
