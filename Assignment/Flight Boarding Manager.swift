
// Swift Challenge 01 — Flight Boarding Manager
// Beginner → Intermediate
//
// Started working on this project at the airport
// while waiting for my flight.
//
// A little Swift practice before takeoff! ✈️
//
// Concepts I'm practising:
// - Structs
// - Classes
// - Initializers
// - Functions
// - Arrays
// - Basic conditional statements
//
// AI assistance:
// Used ChatGPT for the problem statement, learning hints,
// and code review. Implementation attempted independently.

import Foundation

struct Passenger {
    let name: String
    let seatNumber: String
    let boardingGroup: Int
    var hasBoarded: Bool

    init(
        name: String,
        seatNumber: String,
        boardingGroup: Int,
        hasBoarded: Bool = false
    ) {
        self.name = name
        self.seatNumber = seatNumber
        self.boardingGroup = boardingGroup
        self.hasBoarded = hasBoarded
    }
}

typealias Passengers = Passenger

class Flight {
    let flightNumber: String
    let destination: String
    private(set) var passengers: [Passenger]

    init(
        flightNumber: String,
        destination: String,
        passengers: [Passenger] = []
    ) {
        self.flightNumber = flightNumber
        self.destination = destination
        self.passengers = passengers
    }

    convenience init(
        flightNumber: String,
        destination: String,
        passengers passenger: Passenger
    ) {
        self.init(
            flightNumber: flightNumber,
            destination: destination,
            passengers: [passenger]
        )
    }

    func addPassenger(_ passenger: Passenger) {
        passengers.append(passenger)
    }

    func addPassengers(_ newPassengers: [Passenger]) {
        passengers.append(contentsOf: newPassengers)
    }

    @discardableResult
    func boardPassenger(named name: String) -> Bool {
        guard let index = passengers.firstIndex(where: { $0.name == name }) else {
            print("Passenger \(name) was not found.")
            return false
        }

        if passengers[index].hasBoarded {
            print("\(name) has already boarded.")
            return true
        }

        passengers[index].hasBoarded = true
        print("\(name) has boarded the flight.")
        return true
    }

    @discardableResult
    func boardPassengers() -> Bool {
        for index in passengers.indices {
            passengers[index].hasBoarded = true
        }

        print("All passengers have boarded.")
        return boardingComplete()
    }

    @discardableResult
    func BoardPassenger(named name: String) -> Bool {
        boardPassenger(named: name)
    }

    func showPassengers() {
        if passengers.isEmpty {
            print("There are no passengers on this flight.")
            return
        }

        print("Passengers for flight \(flightNumber) to \(destination):")
        for passenger in passengers {
            let status = passenger.hasBoarded ? "Boarded" : "Pending"
            print(
                "\(passenger.name) | Seat \(passenger.seatNumber) | " +
                "Group \(passenger.boardingGroup) | \(status)"
            )
        }
    }

    func ShowPassengers() {
        showPassengers()
    }

    func showPendingPassengers() {
        let pendingPassengers = passengers.filter { !$0.hasBoarded }

        if pendingPassengers.isEmpty {
            print("There are no passengers waiting to board.")
            return
        }

        print("Passengers who have not boarded:")
        for passenger in pendingPassengers {
            print("\(passenger.name) | Seat \(passenger.seatNumber)")
        }
    }

    func boardingComplete() -> Bool {
        !passengers.isEmpty && passengers.allSatisfy { $0.hasBoarded }
    }
}
