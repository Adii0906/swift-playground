
import Foundation

// ==========================================
// SWIFT 30-MINUTE CODING CHALLENGE ASSIGNMENT
// Topics: Arrays, Sets, Functions, Structs
// ==========================================


// ==========================================
// QUESTION 1: ARRAY OPERATIONS
// Difficulty: Beginner
// Time: 4 Minutes
// ==========================================

// Given an array of programming languages:

var languages: [String] = [
    "Swift",
    "Python",
    "Java",
    "JavaScript"
]

// TASKS:
// 1. Print the total number of languages.
let countn=languages.count
print(countn)
// 2. Print the first and last language.
let first=languages.first
let last=languages.last
print(first)
print(last)
// 3. Add "C++" to the array.
languages.append("C++")
// 4. Insert "Kotlin" at index 2.
languages.index(contentof("Kotlin",at:2))
// 5. Remove "Java" from the array.
languages.remove("java")
// 6. Print the final array.
print(languages)



// ==========================================
// QUESTION 2: FUNCTIONS AND ARRAYS
// Difficulty: Beginner → Intermediate
// Time: 5 Minutes
// ==========================================

// let numbers: [Int] = [10, 25, 30, 45, 50, 65, 70] TO DO IN FOR LOOP LATER

// TASKS:
// 1. Create a function called findEvenNumbers.
// 2. The function should accept an array of integers.
// 3. Return a new array containing only even numbers.
// 4. Print the returned array.
// 5. BONUS: Find and print the largest number.

// Expected even numbers:
// [10, 30, 50, 70]

// YOUR CODE HERE:
func  findEvenNumber(number:Int)->Bool{
    if number%2==0{
        return true
    }
    return false 
}
print(findEvenNumber(number: 20))


// ==========================================
// QUESTION 3: SET OPERATIONS
// Difficulty: Intermediate
// Time: 6 Minutes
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

// TASKS:
// 1. Find students present in BOTH groups.
// 2. Find students present ONLY in Group A.
// 3. Find students present ONLY in Group B.
// 4. Find ALL unique students from both groups.
//
// NOTE:
// Sets contain only unique values.
// Sets do not guarantee element ordering.
//
// YOUR CODE HERE:





// ==========================================
// QUESTION 4: STRUCTS AND FUNCTIONS
// Difficulty: Intermediate → Advanced
// Time: 7 Minutes
// ==========================================

struct ProductModel {
    let title: String
    let price: Int

    init(title:String,price:Int){
        self.title=title
        self.price=price
    }
}

// TASKS:
// 1. Create an array containing at least 5 products.
// 2. Create a function called findExpensiveProducts.
// 3. Pass the product array as a parameter.
// 4. Return products whose price is greater than 50000
// 5. Print the title and price of each expensive product.
// 6. Calculate and print the total price of all products.
//
// BONUS:
// Find the cheapest product.
//
// YOUR CODE HERE:
var products:[String]=["Apple","Windows","Watchos","Visionos","ASUS"]
var price:[Int]=[120000,89000,45000,6000,9000]
func findExpensiveProducts(products:[String])->String{
    if product>50000{
        print("This is the product that are expensive",product)
    }
    else{
        return false
    }
    let add:Int=price+price
    print(add)
}



// ==========================================
// QUESTION 5: MINI SHOPPING CART
// Difficulty: Advanced
// Time: 8 Minutes
// ==========================================

struct Product {
    let id: Int
    let name: String
    let price: Int

    init(id:Int,name:String,price:Int){
        self.id=id
        self.name=name
        self.price=price
    }
}

// PRODUCT DATA:
// Create an array containing these products:
//
// ID: 1 | Apple    | ₹100
// ID: 2 | Banana   | ₹50
// ID: 3 | Orange   | ₹80
// ID: 4 | Laptop   | ₹50000
// ID: 5 | Keyboard | ₹1500


var name:[String]=["Apple","Banana","Orange","Laptop","Keyboard"]
var id:[Int]=[1,2,3,4,5]
var price:[Int]=[100,50,80,50000,1500
]
// SHOPPING CART:
var cart: [Int] = [1, 2, 3, 4, 1]

// TASKS:
// 1. Store all five products in an array.
// 2. Create a function called findProduct.
//    - Accept a product ID.
//    - Search for that product in the array.
//    - Return the matching product if found.
//    - Handle the case when the product doesn't exist.

func findProduct(product:String)->String{


}
//
// 3. Calculate the total cart price.
//    - Use the product IDs in the cart.
//    - Remember that Apple appears twice.
//
// 4. Use a Set to find the unique product IDs.
//
// 5. Print a shopping cart receipt containing:
//    - Product name
//    - Product price
//    - Total number of items
//    - Number of unique products
//    - Final cart price
//
// EXPECTED OUTPUT:
//
// SHOPPING CART
//
// Apple       ₹100
// Banana      ₹50
// Orange      ₹80
// Laptop      ₹50000
// Apple       ₹100
//
// Unique Products: 4
// Total Items: 5
// Total Price: ₹50330
//
// YOUR CODE HERE:
