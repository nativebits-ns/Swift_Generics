import Foundation

// 5.1 Maximum Value Function
func findMax<T: Comparable>(_ array: [T]) -> T? {
    guard var maxVal = array.first else {
        return nil
    }

    for element in array.dropFirst() {
        if element > maxVal {
            maxVal = element
        }
    }
    return maxVal
}

print(findMax([3, 11, 7, 2]) ?? -1) // Output: 11
print(findMax(["apple", "zebra"]) ?? "") // Output: zebra


// 5.2 Dot Product Function
func dotProduct<T: Numeric>(_ a: [T], _ b: [T]) -> T {
    var result: T = 0
    for i in 0..<a.count {
        result += a[i] * b[i]
    }
    return result
}

 print(dotProduct([1, 2, 3], [4, 5, 6])) // Output: 32
