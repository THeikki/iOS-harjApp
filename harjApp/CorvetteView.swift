import SwiftUI

struct CorvetteView: View {
    var body: some View {
        ZStack {
            VStack {
                Image("corvette")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 250)
               
                Text("Chervolet Corvette")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 20)
               
                Text("Max power: 420\nAcceleration 0-100 km/h: 3,2\nDisplacement: 4,333 cm^3\nTop speed: 300 km/h\nManufacturer: Chervolet ")
                    .multilineTextAlignment(.leading)
                    .padding()
                    .lineLimit(nil)
                    .background(Color.orange)
                    .cornerRadius(5)
                Spacer()
            }
        }
        .frame(width: 380, height: 670)
        .background(LinearGradient(gradient:
                Gradient(colors: [.white, .green]),
                startPoint: .top, endPoint: .bottom))
        .ignoresSafeArea()
    }
}

struct CorvetteView_Previews: PreviewProvider {
    static var previews: some View {
        CorvetteView()
    }
}
