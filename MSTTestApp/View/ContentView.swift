//
//  ContentView.swift
//  MSTTestApp
//
//  Created by Vladislav Andreev on 19.12.2025.
//

import SwiftUI

struct ContentView: View {
    
    @AppStorage("podpiska") private var podpiska: String = ""
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.yellow, .orange],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack {
                Consts.Images.logo
                
                Text("Тип выбранной подписки: \(podpiska)")
                    .foregroundStyle(.white)
                    .font(.system(size: 20, weight: .bold))
                
                
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}

