import Foundation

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
