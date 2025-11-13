import SwiftUI

struct GameView: View {
    @State private var playerNum = ""
    @State private var cpuNum = ""
    @State private var playerScore = 0
    @State private var cpuScore = 0
    @State private var showPopUp = false
    @State private var showPopUp2 = false
    @State var win = false
    
    var body: some View {
        ZStack {
            VStack{
                Spacer()
                Text("Guess number 1 to 3")
                    .font(.system(size: 30))
                    .padding()
                    
                Spacer()
                
                HStack{
                    Spacer()
                    VStack{
                        Text("Player")
                            .font(.headline)
                            .padding(10)
                            .foregroundColor(Color.black)
                        Text(String(playerScore))
                            .font(.title)
                            .foregroundColor(win ? Color.blue : Color.black)
                            .scaleEffect(win ? 1.3 : 1)
                            .animation(.easeOut)
                    }
                    Spacer()
                    VStack{
                        Text("Cpu")
                            .font(.headline)
                            .padding(10)
                            .foregroundColor(Color.black)
                        Text(String(cpuScore))
                            .font(.title)
                            .foregroundColor(Color.black)
                            
                    }
                    Spacer()
                }
                Spacer()
                PopUpView(showwin: $showPopUp, showlose: $showPopUp2)
                HStack{
                    Spacer()
                    TextField("", text: $playerNum)
                        .font(.system(size: 30))
                        .padding()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.white)
                        .frame(width: 100, height: 100)
                        .background(Color.black)
                        .keyboardType(.numbersAndPunctuation)
                        .cornerRadius(5)
                    Spacer()
                    
                    Text(cpuNum)
                        .font(.system(size: 30))
                        .padding()
                        .foregroundColor(.white)
                        .frame(width: 100, height: 100)
                        .background(Color.red)
                        .cornerRadius(5)
                    Spacer()
                }
                Spacer()
                Button(action: {
                    
                    self.win = false
                    let cpuRand = Int.random(in: 1...3)
                    cpuNum = String(cpuRand)
                    
                    if playerNum == cpuNum {
                        self.win = true
                        playerScore += 1
                    }
                    else {
                        cpuScore += 1
                    }
                        
                    if(playerScore == 3){
                        self.win = false
                        self.showPopUp = true
                        withAnimation(.linear(duration: 4.0)) {
                            showPopUp.toggle()
                            }
                        playerScore = 0
                        cpuScore = 0
                        cpuNum = ""
                        playerNum = ""
                    }
                    if(cpuScore == 3){
                        self.showPopUp2 = true
                        withAnimation(.linear(duration: 4.0)) {
                            showPopUp2.toggle()
                            }
                        playerScore = 0
                        cpuScore = 0
                        cpuNum = ""
                        playerNum = ""
                    }
                    
                }, label: {
                    Text("Guess")
                        .padding(10)
                        .background(Color.blue)
                        .cornerRadius(10)
                        .font(.title)
                        .accentColor(.black)
                })
                Spacer()
            }
        }
        .background(LinearGradient(gradient:
                Gradient(colors: [.white, .green]),
                startPoint: .top, endPoint: .bottom))
        .ignoresSafeArea()
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
    }
}
