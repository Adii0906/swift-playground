import Foundation

enum BankError: Error {
    case invalidAmount
    case insufficientBalance
}

struct BankAccount {
    let accountHolder: String
    private(set) var balance: Double
    private(set) var transactions: [String] = []

    init(accountHolder: String, openingBalance: Double) {
        self.accountHolder = accountHolder
        self.balance = max(openingBalance, 0)
    }

    mutating func deposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankError.invalidAmount
        }

        balance += amount
        transactions.append("Deposited: \(amount)")
    }

    mutating func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankError.invalidAmount
        }

        guard amount <= balance else {
            throw BankError.insufficientBalance
        }

        balance -= amount
        transactions.append("Withdrawn: \(amount)")
    }

    func showTransactions() {
        print("\nTransaction history for \(accountHolder):")
        if transactions.isEmpty {
            print("No transactions.")
        } else {
            for transaction in transactions {
                print("- \(transaction)")
            }
        }
        print("Current balance: \(balance)")
    }
}

var account = BankAccount(accountHolder: "Aditya", openingBalance: 1000)

do {
    try account.deposit(500)
    try account.withdraw(200)
    try account.withdraw(2000)
} catch BankError.invalidAmount {
    print("The amount must be greater than zero.")
} catch BankError.insufficientBalance {
    print("The account has insufficient balance.")
} catch {
    print("An unknown error occurred.")
}

account.showTransactions()
