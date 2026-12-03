import Foundation
// NOTE: PRIVATE AND PUBLIC ARE BY FAR THE MOST MCOOMON BUT THERE ARE MANUY OTHER 
// OPEN PUBLIC INTRENAL FILEPRIVATE PRIVATE
struct MovieMode{
    let title:String
    let genere:MovieGenere
    private(set) var isfav:Bool = false

    
    func updatedFav(newValue:Bool)->MovieMode{
        MovieMode(title: title, genere: genere, isfav: newValue)
    }

    mutating func updateFav(newValue:Bool){
        isfav=newValue
    }

}

enum MovieGenere{
    case comdey,action,horrot
}

struct MovieManager{
    var move1=MovieMode(title: "avatat", genere: .action)
    // private
    private var move2=MovieMode(title: "Iron Man", genere: .action)
    // The value is readable, but its setter is private.
    private(set) var movie3=MovieMode(title: "Hulk", genere: .action)

    mutating func updateMovie3(newValue:Bool){
        movie3.updateFav(newValue: newValue)
    }

    
}


var manager=MovieManager()
let somevalue=manager.move1.updatedFav(newValue: true)
print(manager.move1.title)

//V1
let movie1=manager.move1
manager.move1.updateFav(newValue: true)