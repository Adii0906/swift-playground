
import Foundation

// ==========================================
// SWIFT 30-MINUTE CODING CHALLENGE ASSIGNMENT
// Topics: Arrays, Sets, Functions, Structs
// ==========================================


// ==========================================
// QUESTION 1: ARRAY OPERATIONS
// ==========================================

var languages: [String] = [
    "Swift",
    "Python",
    "Java",
    "JavaScript"
]

// 1. Print the total number of languages.
let countn = languages.count
print(countn)

// 2. Print the first and last language.
let first = languages.first
let last = languages.last
print(first)
print(last)

// 3. Add "C++" to the array.
languages.append("C++")

// 4. Insert "Kotlin" at index 2.
languages.insert("Kotlin", at: 2)

// 5. Remove "Java" from the array.
languages.remove(at: 2)

// 6. Print the final array.
print(languages)


// ==========================================
// QUESTION 2: FUNCTIONS AND ARRAYS
// ==========================================

// Array version: TO DO AFTER LEARNING FOR LOOPS.

func findEvenNumber(number: Int) -> Bool {
    if number % 2 == 0 {
        return true
    }
    return false
}

print(findEvenNumber(number: 20))


// ==========================================
// QUESTION 3: SET OPERATIONS
// ==========================================

let groupA: Set<String> = [
    "Aditya",
    "Rahul",
    "Kiran",
    "Arjun"
]

let groupB: Set<String> = [
    "Rahul",
    "Kiran",
    "Sneha",
    "Priya"
]

// 1. Find students present in BOTH groups.
let findduplicate = groupA.intersection(groupB)
print(findduplicate)

// 2. Find students present ONLY in Group A.
let onlyA = groupA.subtracting(groupB)
print(onlyA)

// 3. Find students present ONLY in Group B.
let onlyB = groupB.subtracting(groupA)
print(onlyB)

// 4. Find ALL unique students from both groups.
let unique = groupA.union(groupB)
print(unique)


// ==========================================
// QUESTION 4: STRUCTS AND FUNCTIONS
// ==========================================

struct ProductModel {
    let title: String
    let price: Int

    init(title: String, price: Int) {
        self.title = title
        self.price = price
    }
}

// 1. Create an array containing at least 5 products.

let products: [ProductModel] = [
    ProductModel(title: "Apple", price: 100),
    ProductModel(title: "Windows", price: 89000),
    ProductModel(title: "Watchos", price: 45000),
    ProductModel(title: "Visionos", price: 6000),
    ProductModel(title: "ASUS", price: 9000)
]

// Access individual products without loops.

print(products[0].title, products[0].price)
print(products[1].title, products[1].price)
print(products[2].title, products[2].price)
print(products[3].title, products[3].price)
print(products[4].title, products[4].price)

// Check an individual product.

if products[1].price > 50000 {
    print("Expensive product:", products[1].title)
}

// Function to check one product's price.

func isExpensive(product: ProductModel) -> Bool {
    if product.price > 50000 {
        return true
    }
    return false
}

print(isExpensive(product: products[1]))
print(isExpensive(product: products[2]))

// TODO AFTER LEARNING LOOPS:
// Find all expensive products.
// Calculate the total price of all products.
// Find the cheapest product.


// ==========================================
// QUESTION 5: MINI SHOPPING CART
// ==========================================

struct Product {
    let id: Int
    let name: String
    let price: Int

    init(id: Int, name: String, price: Int) {
        self.id = id
        self.name = name
        self.price = price
    }
}

// PRODUCT DATA:

var name: [String] = [
    "Apple", "Banana", "Orange", "Laptop", "Keyboard"
]

var id: [Int] = [1, 2, 3, 4, 5]

var price: [Int] = [100, 50, 80, 50000, 1500]

// 1. Store all five products in an array.

let shoppingProducts: [Product] = [
    Product(id: 1, name: "Apple", price: 100),
    Product(id: 2, name: "Banana", price: 50),
    Product(id: 3, name: "Orange", price: 80),
    Product(id: 4, name: "Laptop", price: 50000),
    Product(id: 5, name: "Keyboard", price: 1500)
]

// SHOPPING CART:
var cart: [Int] = [1, 2, 3, 4, 1]

// 2. Find a product using its ID.
// No loops: check each product individually.

func findProduct(productID: Int) -> Product? {

    if shoppingProducts[0].id == productID {
        return shoppingProducts[0]
    }

    if shoppingProducts[1].id == productID {
        return shoppingProducts[1]
    }

    if shoppingProducts[2].id == productID {
        return shoppingProducts[2]
    }

    if shoppingProducts[3].id == productID {
        return shoppingProducts[3]
    }

    if shoppingProducts[4].id == productID {
        return shoppingProducts[4]
    }

    return nil
}

// Test product search.

if let foundProduct = findProduct(productID: 1) {
    print(foundProduct.name, foundProduct.price)
}

// 3. Calculate total cart price.
// Manually access the five cart items.

let item1 = findProduct(productID: cart[0])
let item2 = findProduct(productID: cart[1])
let item3 = findProduct(productID: cart[2])
let item4 = findProduct(productID: cart[3])
let item5 = findProduct(productID: cart[4])

let cartTotal =
    (item1?.price ?? 0) +
    (item2?.price ?? 0) +
    (item3?.price ?? 0) +
    (item4?.price ?? 0) +
    (item5?.price ?? 0)

// 4. Find unique product IDs.

let uniqueProductIDs = Set(cart)

// 5. Print shopping cart receipt.

print("\nSHOPPING CART")

if let product = item1 {
    print(product.name, "₹\(product.price)")
}

if let product = item2 {
    print(product.name, "₹\(product.price)")
}

if let product = item3 {
    print(product.name, "₹\(product.price)")
}

if let product = item4 {
    print(product.name, "₹\(product.price)")
}

if let product = item5 {
    print(product.name, "₹\(product.price)")
}

print("\nUnique Products:", uniqueProductIDs.count)
print("Total Items:", cart.count)
print("Total Price: ₹\(cartTotal)")

// TODO AFTER LEARNING LOOPS:
// Automate product searching and receipt generation.
