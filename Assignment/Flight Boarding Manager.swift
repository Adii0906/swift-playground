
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

struct Passengers {
    let name: String
    let seatNumber: String
    let boardingGroup: Int
    let hasBoarded: Bool
}

class Flight {
    let flightNumber: String
    let destination: String
    let passengers: [Passengers]

    init(flightNumber: String, destination: String, passengers: Passengers) {
        self.flightNumber = flightNumber
        self.destination = destination
        self.passengers = passengers

        // ADD THE PASSENGERS
        // TODO: Implement passenger creation and storage.

        func addPassengers() -> String {
            Passengers(
                name: "Aditya J",
                seatNumber: A2,
                boardingGroup: 38,
                hasBoarded: true
            )
        }

        // BOARD THE PASSENGERS
        // TODO: Implement passenger boarding logic.

        func BoardPassenger() -> String {
            let board = addPassengers()

            if board == true {
                print("Passenger has boarded the flight")
            } else {
                print("Please board the flight")
            }

            // Display all the passengers
            func ShowPassengers() -> Bool {
                addPassengers()
            }

            // Display passengers who haven't boarded
            func showPendingPassengers() -> String {
                ShowPassengers()
            }

            // Check whether everyone has boarded
            func boardingComplete() -> Bool {
                if board == true {
                    print("Boarding Completed")
                } else {
                    return false
                }
            }
        }
    }
}
