import Foundation

struct Book {
    let title: String
    let author: String
    let publicationYear: Int
    var isAvailable: Bool

    init(
        title: String,
        author: String,
        publicationYear: Int,
        isAvailable: Bool = true
    ) {
        self.title = title
        self.author = author
        self.publicationYear = publicationYear
        self.isAvailable = isAvailable
    }
}

struct Library {
    let name: String
    var books: [Book]

    init(name: String, books: [Book] = []) {
        self.name = name
        self.books = books
    }

    mutating func addBook(_ book: Book) {
        if findBook(title: book.title) != nil {
            print("\"\(book.title)\" already exists in \(name).")
            return
        }

        books.append(book)
        print("Added \"\(book.title)\" to \(name).")
    }

    @discardableResult
    mutating func removeBook(title: String) -> Bool {
        guard let index = books.firstIndex(where: {
            $0.title.lowercased() == title.lowercased()
        }) else {
            print("Book \"\(title)\" was not found.")
            return false
        }

        let removedBook = books.remove(at: index)
        print("Removed \"\(removedBook.title)\" from \(name).")
        return true
    }

    func findBook(title: String) -> Book? {
        books.first(where: {
            $0.title.lowercased() == title.lowercased()
        })
    }

    @discardableResult
    mutating func borrowBook(title: String) -> Bool {
        guard let index = books.firstIndex(where: {
            $0.title.lowercased() == title.lowercased()
        }) else {
            print("Book \"\(title)\" was not found.")
            return false
        }

        if !books[index].isAvailable {
            print("\"\(books[index].title)\" is already borrowed.")
            return false
        }

        books[index].isAvailable = false
        print("Borrowed \"\(books[index].title)\".")
        return true
    }

    @discardableResult
    mutating func returnBook(title: String) -> Bool {
        guard let index = books.firstIndex(where: {
            $0.title.lowercased() == title.lowercased()
        }) else {
            print("Book \"\(title)\" was not found.")
            return false
        }

        if books[index].isAvailable {
            print("\"\(books[index].title)\" is already in the library.")
            return false
        }

        books[index].isAvailable = true
        print("Returned \"\(books[index].title)\".")
        return true
    }

    func showAvailableBooks() {
        let availableBooks = books.filter { $0.isAvailable }

        print("\nAvailable books in \(name):")

        if availableBooks.isEmpty {
            print("No books are currently available.")
            return
        }

        for book in availableBooks {
            print("- \(book.title) by \(book.author) (\(book.publicationYear))")
        }
    }

    func showAllBooks() {
        print("\nBooks in \(name):")

        if books.isEmpty {
            print("The library is empty.")
            return
        }

        for book in books {
            let status = book.isAvailable ? "Available" : "Borrowed"
            print("- \(book.title) by \(book.author) (\(book.publicationYear)) | \(status)")
        }

        print("Available book count: \(availableBookCount)")
    }

    var availableBookCount: Int {
        books.filter { $0.isAvailable }.count
    }
}

var cityLibrary = Library(name: "City Library")

cityLibrary.addBook(
    Book(title: "The Swift Programming Language", author: "Apple", publicationYear: 2025)
)
cityLibrary.addBook(
    Book(title: "Clean Code", author: "Robert C. Martin", publicationYear: 2008)
)
cityLibrary.addBook(
    Book(title: "The Pragmatic Programmer", author: "David Thomas", publicationYear: 2019)
)

cityLibrary.showAllBooks()
cityLibrary.borrowBook(title: "Clean Code")
cityLibrary.showAvailableBooks()
cityLibrary.returnBook(title: "Clean Code")

if let foundBook = cityLibrary.findBook(title: "Clean Code") {
    print("\nFound: \(foundBook.title) by \(foundBook.author)")
}

cityLibrary.removeBook(title: "The Pragmatic Programmer")
cityLibrary.showAllBooks()