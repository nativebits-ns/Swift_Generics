import Foundation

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
