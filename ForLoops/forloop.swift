import Foundation

for x in 0..<100{
    print(x)
}

// CREATING AN ARRAY TO STORE THE VALUES AND THEN USING FOR LOOP TO PRINT THE VALUES IN THE ARRAY
let MyArray = [1,2,3,4,5,6,7,8,9,10]
for y in MyArray{
    print(y)
}
var secondArray = []

for item in MyArray{
    secondArray.append(item)
    if item==1{
        print("This is the first item in the array")
    }
    else{
        print("This is not the first item in the array")
    }
}
print(secondArray)

struct LessonsModel{
    let title:String
    let isFav:Bool
}

let alllesson=[
    LessonsModel(title: "Lesson 1", isFav: true),
    LessonsModel(title: "Lesson 2", isFav: false),
    LessonsModel(title: "Lesson 3", isFav: true),
    LessonsModel(title: "Lesson 4", isFav: false),
]

for lesson in alllesson{
    if lesson.isFav{
        favoriteLessons.append(lesson)
    }
}
print(favoriteLessons)

for (index, lesson) in alllesson.enumerated(){
    if index==1{
        break
        // continue
    }
    
    print("index:\(index), title:\(lesson.title), isFav:\(lesson.isFav)")
}