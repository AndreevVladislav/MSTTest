//
//  RootView.swift
//  MSTTestApp
//
//  Created by Vladislav Andreev on 19.12.2025.
//

import Foundation
import SwiftUI

struct RootView: View {
    
    @AppStorage("showOnboarding") private var showOnboarding: Bool = true
    @AppStorage("showPayWall") private var showPayWall: Bool = true
    @AppStorage("podpiska") private var podpiska: String = ""

    var body: some View {
        contentView()
            .onAppear {
                if podpiska == "" {
                    showPayWall = true
                }
            }
    }
    
    @ViewBuilder
    private func contentView() -> some View {
        if showOnboarding {
            OnboardingView()
        } else if showPayWall {
            PaywallView()
        } else {
            ContentView()
        }
    }
}

#Preview {
    RootView()
}
