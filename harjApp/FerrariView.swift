import SwiftUI

struct FerrariView: View {
    var body: some View {
        ZStack {
            VStack {
                Image("ferrari")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 250)
                
                Text("Ferrari SF90 Stradale")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 20)
        
                Text("Max power: 520\nAcceleration 0-100 km/h: 2,9\nDisplacement: 5,333 cm^3\nTop speed: 350 km/h\nManufacturer: Ferrari")
                    .multilineTextAlignment(.leading)
                    .padding()
                    .lineLimit(nil)
                    .background(Color.orange)
                    .cornerRadius(5)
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

struct FerrariView_Previews: PreviewProvider {
    static var previews: some View {
        FerrariView()
    }
}
