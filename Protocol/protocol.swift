import Foundation

struct employeeModel:EmpolyeehasName{
    let name:String
    let is_permium:Bool
    let order:Int
}

// protocol is a list of methods and properties that a class, struct, or enum must implement. It defines a blueprint for functionality without providing the implementation itself.

protocol EmpolyeehasName{
    let name:String
}


// BASES
struct contentview:View{
    var body:some View{
        Text("Hello World")

    }
}

