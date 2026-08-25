import Foundation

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
