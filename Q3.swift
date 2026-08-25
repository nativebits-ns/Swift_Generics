import Foundation

// 3.1 Generic printArray Function
func printArray(_ array: [any Any]) {
    for element in array {
        print(element)
    }
}

printArray(["Swift", 1, false])
 // Output:
 // Swift
 // 1
 // false


// 3.2 Generic mergeSort Function
func mergeSort<T: Comparable>(_ array: [T]) -> [T] {
    guard array.count > 1 else { return array }
    
    let middle = array.count / 2
    let left = mergeSort(Array(array[..<middle]))
    let right = mergeSort(Array(array[middle...]))
    
    return merge(left, right)
}

private func merge<T: Comparable>(_ left: [T], _ right: [T]) -> [T] {
    var result = [T]()
    var lIndex = 0
    var rIndex = 0
    
    while lIndex < left.count && rIndex < right.count {
        if left[lIndex] <= right[rIndex] {
            result.append(left[lIndex])
            lIndex += 1
        } else {
            result.append(right[rIndex])
            rIndex += 1
        }
    }
    
    if lIndex < left.count {
        result.append(contentsOf: left[lIndex...])
    }
    if rIndex < right.count {
        result.append(contentsOf: right[rIndex...])
    }
    
    return result
}

print(mergeSort([5, 2, 8, 1, 9])) // Output: [1, 2, 5, 8, 9]
