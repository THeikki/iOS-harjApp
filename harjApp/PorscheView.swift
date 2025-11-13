import SwiftUI

struct PorscheView: View {
    var body: some View {
        ZStack {
            VStack {
                Image("porsche")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 250)
                
                Text("Porsche 911 GT3")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 20)
                
                Text("Max power: 550\nAcceleration 0-100 km/h: 3,0\nDisplacement: 3,333 cm^3\nTop speed: 300 km/h\nManufacturer: Porsche")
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

struct PorscheView_Previews: PreviewProvider {
    static var previews: some View {
        PorscheView()
    }
}
