import Foundation

// Dictionary ARE THE THE FASTEST WAY TO ACCES THE DATA IN THE SWE THERE ARE KEY AND VALUE IN THE DICT TO ACCES THE VALUE 
var fruitset:Set<String> = [] // This is an empty set of strings that will be used to store the keys from the dictionary. A set is a collection type that stores unique values without any particular order.
var finalfruit:[String] = [] // This is an empty array of strings that will be used to store the keys from the dictionary.

var myfruitdictionary = ["apple": 1, "banana": 2, "orange": 3] // Dictionary is a collection type that stores key-value pairs. Each key in a dictionary is unique, and it maps to a specific value. In this example, the keys are fruit names (strings), and the values are integers representing some associated data (like quantity or ID).

let item=myfruitdictionary["apple"] 

let item2=finalfruitdictionary["banana"]

var anotherfruitdictionary: [String : Int] = ["grape": 4, "kiwi": 5, "mango": 6] // Another dictionary with different fruit names as keys and integers as values.

var anotherfruitdictionary2: [String : Int] = ["grape": 4, "kiwi": 5, "mango": 6] // Another dictionary with different fruit names as keys and integers as values.

let item3=anotherfruitdictionary["grape"] // Accessing the value associated with the key "grape" in anotherfruitdictionary.

anotherfruitdictionary["grape"] = 10 // Updating the value associated with the key "grape" in anotherfruitdictionary to 10.

print(anotherfruitdictionary) // Printing the updated anotherfruitdictionary to the console.

anotherfruitdictionary2.removeValue(forKey: "kiwi") // Removing the key-value pair for "kiwi" from anotherfruitdictionary2.
anotherfruitdictionary2.removeAll()

// ACCESING THE KEYS AND VALUES IN THE DICTIONARY IS THE FASTEST WAY 

struct PostModel {
    let id:String
    let title:String
}

var postArray:[PostModel] = [
    PostModel(id: "1", title: "First Post"),
    PostModel(id: "2", title: "Second Post"),
] // An empty array of PostModel instances.

if postArray.indices.contains(1){
    let post = postArray[1] // Accessing the second element in the postArray safely by checking if the index exists.
    print(post) // Printing the title of the second post to the console.
}

var postDictionary: [String: PostModel] = [
    "abc123": PostModel(id: "abc123", title: "First Post"),
    "def456": PostModel(id: "def456", title: "Second Post"),
] // An empty dictionary that will map string keys to PostModel instances.

let mynewitem = postDictionary["abc123"] // Accessing the PostModel associated with the key "abc123" in postDictionary.
print(mynewitem)


