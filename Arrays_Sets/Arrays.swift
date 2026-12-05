import Foundation

// Arrays, Sets
// Creating two var to see the diff about the var and array how we can create multiple item
let apple="apple"
let orange="orange"

// THIS IS AN ARRAY TO STORE THE MULTIPLE VAL
let fruits:[String]=["Apple","Orange"]
let fruits1:[String]=["Apple","Orange"]
let fruits:Array<String>=["Apple","Orange"]

let myBool=[true,false,true]

func dosomething(values:[String]){

}

let myfruitarray:[String]=["Apple","Orange","Banana"]

// count of fruit
let count=myfruitarray.count
let firstItem=myfruitarray.first
let lastime=fruitarray.last


if let firstitem=fruitarray.first{
    //first class
}
// myfruitarray=myfruitarray+["apppleee"]
// myfruitarray.append("str")
myfruitarray.append(contentsOf: ["banana","apple"])

// indexing
// myfruitarray[2]

let firstname=myfruitarray.first
let lastname=myfruitarray.last

myfruitarray.insert("watermallor", at: 2)

myfruitarray.insert(contentsOf: ["AppleSS","Tangle"], at: 2)

myfruitarray.remove(at: 1)
myfruitarray.removeAll()

print(myfruitarray)

struct ProductModel{
    let title:String
    let price:Int
}

var myProduct={
    ProductModel(title: "apple", price: 200)
    ProductModel(title: "lappy", price: 2000)
    ProductModel(title: "orange", price: 20)
    ProductModel(title: "twin", price: 2)
    ProductModel(title: "notch", price: 0)
}

// SETS
// SETS HAS UNIQUE VALUE
var Fruitset:Set<Srting>=["Apple","Orange"]
print(Fruitset)

