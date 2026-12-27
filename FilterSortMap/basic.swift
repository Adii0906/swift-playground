import Foundation

struct database{
    let name:String
    let is_permium:Bool
    let order:Int
}

// all usermodel
var alluser:[database] = [
    database(name: "User 1", is_permium: true, order: 1),
    database(name: "User 2", is_permium: false, order: 2),
    database(name: "User 3", is_permium: true, order: 3),
    database(name: "User 4", is_permium: false, order: 4),
]

var premiumUser:[database] = alluser.filter{user in
    return user.is_permium == true
    }



var allpermiumuser2:[database] = alluser.filter{$0.is_permium == true}

// for user in alluser{
//     if user.is_permium{
//         premiumUser.append(user)
//         print("This is a premium user: \(user.name)")
//     }
//     else{
//         print("This is not a premium user: \(user.name)")
//     }
// }

print(allpermiumuser2)

var orderedUser:[database] = alluser.sorted{user1,user2 in
    return user1.order < user2.order
}
print(orderedUser)

var orderedUser2:[database] = alluser.sorted{$0.order < $1.order}

print(orderedUser2)

var userNames:[String] = alluser.map{user in
    return user.name
}
var userNames2:[String] = alluser.map{$0.name}

print(userNames)