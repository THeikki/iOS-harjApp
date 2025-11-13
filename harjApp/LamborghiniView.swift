import SwiftUI

struct LamborghiniView: View {
    var body: some View {
        ZStack {
            VStack {
                Image("lamborghini")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 250)
                
                Text("Lamborghini Aventador")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 20)
                
                Text("Max power: 660\nAcceleration 0-100 km/h: 2,8\nDisplacement: 6,333 cm^3\nTop speed: 350 km/h\nManufacturer: Lamborghini")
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
struct LamborghiniView_Previews: PreviewProvider {
    static var previews: some View {
        LamborghiniView()
    }
}
