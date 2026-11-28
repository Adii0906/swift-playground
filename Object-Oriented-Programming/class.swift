import Foundation

// CLASS ARE SLOW
// CLASS ARE STORED IN THE HEAP
// OBJECTS IN THE HEAP ARE REFERENCE TYPES
// REFERENCES TYPES POINT TO AN OBJECT IN MEMORY AND UPDATE THE OBJECT IN MEMEORY


// ALL OF THE DATA NEED FOR SOME SCREEN
class ScreenViewMode{
    let litle:String
    var showButton:Bool
    
    init(title:String,showButton:Bool){
        self.title=title
        self.showButton=showButton
    }

    deinit{
        // run as the object is being removed from memory
        // struct do not have deinit

    }
    func hideButton(){
        showButton=false
    }
    
    func UpdateShowButton(newValue:Bool){
        showButton=newValue
    }

}

let  ViewModel:ScreenViewModel=ScreenViewModel(title:"screen 1",showButton:true)
ViewModel.showButton=false

ViewModel.hideButton()
viewModel.UpdateShowButton(newValue:false)