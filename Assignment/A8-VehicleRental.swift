import Foundation

protocol Rentable {
    var name: String { get }
    var dailyPrice: Double { get }
    var isAvailable: Bool { get set }

    func rent()
    func returnVehicle()
}

class Car: Rentable {
    let name: String
    let dailyPrice: Double
    var isAvailable: Bool

    init(name: String, dailyPrice: Double) {
        self.name = name
        self.dailyPrice = dailyPrice
        self.isAvailable = true
    }

    func rent() {
        isAvailable = false
    }

    func returnVehicle() {
        isAvailable = true
    }
}

class Bike: Rentable {
    let name: String
    let dailyPrice: Double
    var isAvailable: Bool

    init(name: String, dailyPrice: Double) {
        self.name = name
        self.dailyPrice = dailyPrice
        self.isAvailable = true
    }

    func rent() {
        isAvailable = false
    }

    func returnVehicle() {
        isAvailable = true
    }
}

class VehicleRental {
    private var vehicles: [any Rentable]

    init(vehicles: [any Rentable]) {
        self.vehicles = vehicles
    }

    func rentVehicle(named name: String) {
        guard let vehicle = vehicles.first(where: {
            $0.name.lowercased() == name.lowercased()
        }) else {
            print("Vehicle \"\(name)\" was not found.")
            return
        }

        if vehicle.isAvailable {
            vehicle.rent()
            print("\(vehicle.name) has been rented.")
        } else {
            print("\(vehicle.name) is already rented.")
        }
    }

    func returnVehicle(named name: String) {
        guard let vehicle = vehicles.first(where: {
            $0.name.lowercased() == name.lowercased()
        }) else {
            print("Vehicle \"\(name)\" was not found.")
            return
        }

        vehicle.returnVehicle()
        print("\(vehicle.name) has been returned.")
    }

    func showAvailableVehicles() {
        print("\nAvailable vehicles:")

        let availableVehicles = vehicles.filter { $0.isAvailable }
        if availableVehicles.isEmpty {
            print("No vehicles are available.")
            return
        }

        for vehicle in availableVehicles {
            print("- \(vehicle.name): \(vehicle.dailyPrice) per day")
        }
    }
}

let rental = VehicleRental(vehicles: [
    Car(name: "Swift Sedan", dailyPrice: 2500),
    Bike(name: "City Bike", dailyPrice: 500),
    Car(name: "Family SUV", dailyPrice: 4000)
])

rental.showAvailableVehicles()
rental.rentVehicle(named: "Swift Sedan")
rental.showAvailableVehicles()
rental.returnVehicle(named: "Swift Sedan")
rental.showAvailableVehicles()
