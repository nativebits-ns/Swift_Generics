import Foundation

// 1. GENERIC CLASSES

// 1.1 Generic Pair Class
final class Pair<First, Second> {
    var first: First
    var second: Second
    
    init(first: First, second: Second) {
        self.first = first
        self.second = second
    }
    
    func setFirst(_ value: First) {
        self.first = value
    }
    
    func setSecond(_ value: Second) {
        self.second = value
    }
}

let pair = Pair(first: "Age", second: 25)
print("\(pair.first): \(pair.second)") // Output: Age: 25
pair.setSecond(26)
print("\(pair.first): \(pair.second)") // Output: Age: 26

// 1.2 Generic Cache (LFU Strategy)
final class LFUCache<Key: Hashable, Value> {
    private let capacity: Int
    
    private var values = [Key: Value]()
    private var frequencies = [Key: Int]()
    
    init(capacity: Int) {
        self.capacity = capacity
    }
    
    func get(_ key: Key) -> Value? {
        return values[key]
    }
    
    func set(_ key: Key, value: Value) {
        guard capacity > 0 else { return }
        
        if values[key] != nil {
            values[key] = value
            frequencies[key, default: 0] += 1
            return
        }
        
        if values.count >= capacity {
            removeElement()
        }
        
        values[key] = value
        frequencies[key] = 1
    }
        
    private func removeElement() {
        var minKey: Key?
        var lowestFreq = Int.max
        
        for (key, freq) in frequencies {
            if freq < lowestFreq {
                lowestFreq = freq
                minKey = key
            }
        }
        
        if let keyToEvict = minKey {
            values.removeValue(forKey: keyToEvict)
            frequencies.removeValue(forKey: keyToEvict)
        }
    }
}

let cache = LFUCache<String, Int>(capacity: 2)
cache.set("A", value: 10)
cache.set("B", value: 20) // Cache: [A: freq 1, B: freq 1]
print(cache.get("A") ?? -1) // Output: 10

cache.set("A", value: 50)
cache.set("C", value: 30) // Cache: [A: freq 2, C: freq 1]
print(cache.get("B") ?? -1) // Output: -1 (evicted)

// 2. GENERIC STRUCTS

// 2.1 Generic Point Struct
struct Point<T: FloatingPoint> {
    var x: T
    var y: T
    
    func distance(to target: Point<T>) -> T {
        let dx = x - target.x
        let dy = y - target.y
        return (dx * dx + dy * dy).squareRoot()
    }
}

let p1 = Point(x: 0.0, y: 0.0)
let p2 = Point(x: 3.0, y: 4.0)
print(p1.distance(to: p2)) // Output: 5.0



// 2.2 Generic LinkedList Struct
struct LinkedList<Element: Equatable> {
    private class Node {
        var value: Element
        var next: Node?
        
        init(value: Element, next: Node? = nil) {
            self.value = value
            self.next = next
        }
    }
    
    private var head: Node?
    
    mutating func add(_ value: Element) {
        let newNode = Node(value: value)
        guard let head = head else {
            self.head = newNode
            return
        }
        var current = head
        while let next = current.next {
            current = next
        }
        current.next = newNode
    }
    
    mutating func remove(value: Element) where Element: Equatable {
        while let current = head, current.value == value {
            head = current.next
        }
        
        var current = head
        while let nextNode = current?.next {
            if nextNode.value == value {
                current?.next = nextNode.next
            } else {
                current = current?.next
            }
        }
    }
    
    func contains(value: Element) -> Bool where Element: Equatable {
        var current = head
        while let node = current {
            if node.value == value { return true }
            current = node.next
        }
        return false
    }
}

var list = LinkedList<Int>()
list.add(10)
list.add(20)
print(list.contains(value: 10)) // Output: true
list.remove(value: 10)
print(list.contains(value: 10)) // Output: false

// 3. GENERIC FUNCTIONS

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



// 4. GENERIC ENUMS

// 4.1 Generic MyOptional Enum
enum MyOptional<Wrapped> {
    case some(Wrapped)
    case none
    
    func map<U>(_ transform: (Wrapped) -> U) -> MyOptional<U> {
        switch self {
        case .some(let value):
            return .some(transform(value))
        case .none:
            return .none
        }
    }
}

let num: MyOptional<Int> = .some(10)
let mappedNum = num.map { $0 * 2 } // Output: =.some(20), 20


// 4.2 Generic MyResult Enum
enum MyResult<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)
    
    func map<NewSuccess>(_ transform: (Success) -> NewSuccess) -> MyResult<NewSuccess, Failure> {
        switch self {
        case .success(let value):
            return .success(transform(value))
        case .failure(let error):
            return .failure(error)
        }
    }
}

enum SampleError: Error { case failed }
let result: MyResult<Int, SampleError> = .success(100)
let mappedResult = result.map { "Score: \($0)" } // Output: .success("Score: 100"), "Score: 100"


// 5. TYPE CONSTRAINTS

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


// 6. TYPE CONSTRAINTS VIA WHERE CLAUSES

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

// 7. PROTOCOLS WITH ASSOCIATED TYPES

// 7.1 Displayable Protocol
protocol Displayable {
    associatedtype Value
    func display(_ value: Value)
}

struct StringDisplay: Displayable {
    func display(_ value: String) {
        print("String: \(value)")
    }
}

struct NumberDisplay: Displayable {
    func display(_ value: Int) {
        print("Number: \(value)")
    }
}

StringDisplay().display("Hello") // Output: String: Hello
NumberDisplay().display(101)     // Output: Number: 101



// 7.2 Container Protocol
protocol Container {
    associatedtype Item
    
    var count: Int { get }
    mutating func add(_ item: Item)
    mutating func remove(at index: Int) -> Item
    subscript(index: Int) -> Item { get }
}

struct Stack<Item>: Container {
    private var items = [Item]()
    
    var count: Int { items.count }
    
    mutating func add(_ item: Item) {
        items.append(item)
    }
    
    mutating func remove(at index: Int) -> Item {
        return items.remove(at: index)
    }
    
    subscript(index: Int) -> Item {
        return items[index]
    }
}

var stack = Stack<String>()
stack.add("First")
print(stack[0]) // Output: First

// 8. MODERN SWIFT GENERICS

// 8.1 Opaque Return Type Sequence
func makeSequence<T: Numeric & Comparable>(from n: T) -> some Sequence<T> {
    return sequence(first: T(exactly: 1)!) { current in
        let next = current + 1
        return next <= n ? next : nil
    }
}

print(Array(makeSequence(from: 5)))   // [1, 2, 3, 4, 5]
print(Array(makeSequence(from: 4.5))) // [1.0, 2.0, 3.0, 4.0]

// 8.2 Existential Animal Collection
protocol Animal {
    func describe() -> String
}

struct Dog: Animal {
    func describe() -> String { "I am a Dog" }
}

struct Cat: Animal {
    func describe() -> String { "I am a Cat" }
}

struct Bird: Animal {
    func describe() -> String { "I am a Bird" }
}

let zoo: [any Animal] = [Dog(), Cat(), Bird()]

 for animal in zoo {
     print(animal.describe())
 }
 // Output:
 // I am a Dog
 // I am a Cat
 // I am a Bird


// 8.3 Equatable Comparison: `some` vs `any`
func checkEqualSome<T: Equatable>(_ value: some Equatable, storedConstant: T) -> Bool {
    guard let typedValue = value as? T else {
        return false
    }
    return typedValue == storedConstant
}

func checkEqualAny(_ value: any Equatable, storedConstant: any Equatable) -> Bool {
    func compare<T: Equatable>(_ lhs: T, _ rhs: any Equatable) -> Bool {
        guard let rhsTyped = rhs as? T else { return false }
        return lhs == rhsTyped
    }
    return compare(value, storedConstant)
}

/*
 I would use `some Equatable` when both values share the exact same concrete type known at compile time.
 I would use `any Equatable` when working with dynamic or mixed runtime types that need to be held or passed together.
*/

// 8.4 Primary Associated Type Container & Sum //NS
protocol PrimaryContainer<Item> {
    associatedtype Item
    
    var count: Int { get }
    mutating func add(_ item: Item)
    mutating func remove(at index: Int) -> Item
    subscript(index: Int) -> Item { get }
}

struct Queue<Item>: PrimaryContainer {
    private var elements = [Item]()
    var count: Int { elements.count }

    mutating func add(_ item: Item) {
        elements.append(item)
    }

    mutating func remove(at index: Int) -> Item {
        return elements.remove(at: index)
    }

    subscript(index: Int) -> Item {
        return elements[index]
    }
}

func sum(_ c: some PrimaryContainer<Int>) -> Int {
    var total = 0
    for i in 0..<c.count {
        total += c[i]
    }
    return total
}
var integerQueue = Queue<Int>()
integerQueue.add(100)
integerQueue.add(200)

print(sum(integerQueue)) // Output: 300
