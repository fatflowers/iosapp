import Foundation

enum AddActivityTarget {
    case none
    case single(Pet)
    case multiple
}

struct AddActivityFlow {
    static func target(for pets: [Pet]) -> AddActivityTarget {
        switch pets.count {
        case 0:
            return .none
        case 1:
            return .single(pets[0])
        default:
            return .multiple
        }
    }
}
