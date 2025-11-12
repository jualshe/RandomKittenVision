import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {
    let kittenImages = ["kitten1", "kitten2", "kitten3", "kitten4"]
    
    @State private var currentKitten: String? = nil

    var body: some View {
        VStack {
            // Animated Hummingbird
            RealityView { content in
                
                let floor = ModelEntity(mesh: .generatePlane(width: 10, depth: 10))
                    floor.model?.materials = [SimpleMaterial(color: .green, isMetallic: false)]
                    floor.position = [0, -0.5, 0]
                    content.add(floor)
                
                if let hummingbird = try? Entity.load(named: "hummingbird_anim", in: realityKitContentBundle) {
                    content.add(hummingbird)
                    
                    // Play all baked animations (wing flaps)
                    for anim in hummingbird.availableAnimations {
                        hummingbird.playAnimation(anim.repeat(duration: .infinity))
                    }
                    
                    // Slowly rotate the bird
                    Timer.scheduledTimer(withTimeInterval: 0.02, repeats: true) { _ in
                        hummingbird.transform.rotation *= simd_quatf(angle: 0.002, axis: [0, 1, 0])
                    }
                }
            }
            .frame(height: 300)
            .scaleEffect(2.0)
            .padding()
            .debugOptions([.showStatistics, .showPhysics] as RealityView.DebugOptions)

            
            //Greeting
            Text("Hi there!")
                .font(.title2)
                .padding(.bottom, 10)
            
            Text("This is a random kitten generator!")
                .font(.title3)
                .padding(.bottom, 10)
            
            //Random Kitten Display
            if let kitten = currentKitten {
                Image(kitten)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding()
                    .transition(.opacity.combined(with: .scale))
                    .animation(.easeInOut, value: currentKitten)
            } else {
                Text("Tap the button to see it!")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .padding()
            }
            
            //Buttons
            HStack(spacing: 20) {
                Button("Random Kitten") {
                    if let random = kittenImages.randomElement() {
                        withAnimation {
                            currentKitten = random
                        }
                    }
                }
                .font(.headline)
                .background(Color.blue)
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Button("Clear") {
                    withAnimation {
                        currentKitten = nil
                    }
                }
                .font(.headline)
                .background(Color.cyan)
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
        }
        .padding()
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
