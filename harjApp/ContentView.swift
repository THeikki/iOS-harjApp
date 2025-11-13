import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ZStack {
                VStack{
                    Spacer()
                    NavigationLink(destination: GameView()) {
                        Text("Guess Number")
                            .frame(width: 200, height: 100, alignment: .center)
                            .padding(30)
                            .background(Color.blue)
                            .cornerRadius(10)
                            .font(.title)
                            .accentColor(.black)
                            .aspectRatio(contentMode: .fill)
                    }
                    Spacer()
                    NavigationLink(destination: CarView()) {
                        Image("ferrari")
                            .frame(width: 200, height: 100)
                            .padding(30)
                            .cornerRadius(10)
                            .aspectRatio(contentMode: .fill)
                    }
                    Spacer()
                }
            }
            .frame(width: 480, height: 680)
            .background(LinearGradient(gradient:
                    Gradient(colors: [.white, .green]),
                    startPoint: .top, endPoint: .bottom))
            .ignoresSafeArea()
        }
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            ContentView()
            
        }
    }
}

