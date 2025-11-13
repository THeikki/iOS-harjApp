import SwiftUI

struct CarView: View {
    var body: some View {
        ScrollView {
            ZStack {
                VStack{
                    Text("Dream car collection")
                        .font(.system(size: 30))
                        .padding()
                    Spacer()
                    HStack{
                        NavigationLink(destination: CorvetteView()) {
                            Image("corvette")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 200)
                                .cornerRadius(5)
                                
                            }
                        Spacer()
                        Text("Chervolet Corvette")
                        Spacer()
                    }
                    HStack{
                        NavigationLink(destination: FerrariView()) {
                            Image("ferrari")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 200)
                                .cornerRadius(5)
                            }
                        Spacer()
                        Text("Ferrari SF90 Stradale")
                        Spacer()
                    }
                    HStack{
                        NavigationLink(destination: LamborghiniView()) {
                            Image("lamborghini")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 200)
                                .cornerRadius(5)
                            }
                        Spacer()
                        Text("Lamborghini Aventador")
                        Spacer()
                    }
                    HStack{
                        NavigationLink(destination: PorscheView()) {
                            Image("porsche")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 200)
                                .cornerRadius(5)
                            }
                        Spacer()
                        Text("Porsche 911 GT3")
                        Spacer()
                    }
                    .padding(.bottom,5)
                }
                
            }
            .frame(height: 670)
            .background(LinearGradient(gradient:
                    Gradient(colors: [.white, .green]),
                    startPoint: .top, endPoint: .bottom))
            .ignoresSafeArea()
        }
    }
}

struct CarView_Previews: PreviewProvider {
    static var previews: some View {
        CarView()
    }
}
