import Foundation


struct CarMode {
    let brand: CarBrandOption
    let modelName: String
}

enum CarBrandOption {
    case bmw
    case toyoto
    case ford

    var title: String {
        switch self {
        case .bmw:
            return "BMW"
        case .toyoto:
            return "Toyota"
        case .ford:
            return "Ford"
        }
    }
    
}

// Creating car instances

let car1 = CarMode(brand: .bmw, modelName: "M5")

let car2 = CarMode(brand: .toyoto, modelName: "V3")

let car3 = CarMode(brand: .ford, modelName: "Mustang")

// Accessing properties

print(car1.brand.title)
print(car2.brand.title)
print(car3.brand.title)
