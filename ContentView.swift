//
//  ContentView.swift
//  Demo
//
//  Created by Julia Shevchenko on 11/5/25.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {
    let kittenImages = ["kitten1", "kitten2", "kitten3", "kitten4"]
    
    @State private var currentKitten: String? = nil
    
    var body: some View {
        VStack {
            Model3D(named: "Scene", bundle: realityKitContentBundle)
                .padding(.bottom, 50)

            Text("Hi , Kotiku!!!")
            Text("This is a random kitten generator!")
                .font(.title2)
                .padding(.bottom, 10)

            // Show kitten only if one has been chosen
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
            //randomize button
            Button("Random kitten"){
                if let random = kittenImages.randomElement() {
                    currentKitten = random
                }
                
            }
//            ToggleImmersiveSpaceButton()
            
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
            .background(Color.pink)
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .padding()
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
