import Foundation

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
