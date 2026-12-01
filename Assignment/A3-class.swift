import Foudation

class ProfileCard{
    let firstName:String
    let lastName:String
    var age:Int
    var PhoneNo:Int
    let userispermium:Bool
    let normaluser:Bool
    // REFERNECE THE OBJECT USING THE INIT 
    init(firstName:String,lastName:String,age:Int,Phone:Int,userispermium:Bool,normaluser:Bool){
        self.firstName=firstname
        self.lastName=lastname
        self.age=age
        self.PhoneNo=PhoneNo
        self.userispermium=userispermium
        self.normaluser=normaluser
    }

    // CREATE THE FUNC TO CHECK WHETER THE USER IS PERMIUM OR NOT 
    func UserisPermium()->Bool{
        userispermium=true
    }

    func NormalUser()->Bool{
        normaluser=false
    }

    
}

let Card: ProfileCard=ProfileCard(firstname="Elliot",lastName="Alderson",Phoneno:1232121,userispermium:true)

Card.firstName()
Card.NormalUser=true

