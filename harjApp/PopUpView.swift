import SwiftUI

struct PopUpView: View {
    @Binding var showwin: Bool
    @Binding var showlose: Bool
    
    var body: some View {
        ZStack {
            if(showwin){
                Image("win")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            
            }
            else if(showlose){
                Image("lose")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            }
        }
    }
}
struct PopUpView2: View {
    @Binding var showlose: Bool
   
    var body: some View {
        ZStack {
            if(showlose){
                Image("lose")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            }
        }
    }
}
                 
