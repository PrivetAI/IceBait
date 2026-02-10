import SwiftUI

struct ContentView: View {
    let recipes = ["Bread + Corn", "Worm Mix", "Bloodworm Paste"]
    
    var body: some View {
        NavigationView {
            List(recipes, id: \.self) { recipe in
                HStack {
                    // Custom Icon (Drop)
                    Path { path in
                        path.move(to: CGPoint(x: 10, y: 0))
                        path.addQuadCurve(to: CGPoint(x: 20, y: 15), control: CGPoint(x: 20, y: 5))
                        path.addArc(center: CGPoint(x: 10, y: 15), radius: 10, startAngle: .degrees(0), endAngle: .degrees(180), clockwise: false)
                        path.closeSubpath()
                    }
                    .fill(Color.orange)
                    .frame(width: 20, height: 30)
                    
                    Text(recipe)
                }
            }
            .navigationTitle("IceBait Recipes")
        }
    }
}
