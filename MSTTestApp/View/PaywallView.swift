//
//  PaywallView.swift
//  MSTTestApp
//
//  Created by Vladislav Andreev on 19.12.2025.
//

import Foundation
import SwiftUI

struct PaywallView: View {
    
    @AppStorage("podpiska") private var podpiska: String = ""
    @AppStorage("showPayWall") private var showPayWall: Bool = true
    
    @State private var selectedOptionId: String? = nil
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.yellow, .orange],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack {
                Text("PaywallView")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .bold))
                    .multilineTextAlignment(.center)
                
                OptionCard(
                    title: "Год",
                    subtitle: "Очень выгодно",
                    price: "123 $",
                    isSelected: selectedOptionId == "Год") {
                        selectedOptionId = "Год"
                    }
                
                OptionCard(
                    title: "Месяц",
                    subtitle: "Менее выгодно",
                    price: "60 $",
                    isSelected: selectedOptionId == "Месяц") {
                        selectedOptionId = "Месяц"
                    }
                
                HStack {
                    Spacer()
                    Button(action: {
                        if let podpiska1 = selectedOptionId {
                            podpiska = podpiska1
                            print("Выбрана подписка \(podpiska1)")
                            showPayWall = false
                        }
                    }) {
                        HStack {
                            Text("Продолжить")
                                .foregroundStyle(.black)
                                .padding()
                                .font(.system(size: 18, weight: .medium))
                                .background(.white)
                        }
                        .cornerRadius(18)
                        
                    }
                    .disabled(selectedOptionId == nil)
                }
            }
            .padding()
        }
    }
}

#Preview {
    PaywallView()
}
