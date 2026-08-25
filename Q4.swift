import Foundation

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
