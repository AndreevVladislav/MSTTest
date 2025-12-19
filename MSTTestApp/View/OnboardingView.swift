//
//  OnboardingView.swift
//  MSTTestApp
//
//  Created by Vladislav Andreev on 19.12.2025.
//

import Foundation
import SwiftUI

///TODO: на SE не видно кнопку
struct OnboardingView: View {
    
    @AppStorage("showOnboarding") private var showOnboarding: Bool = true
    
    @State private var currentPage = 0
    
    var body: some View {
        TabView(selection: $currentPage) {
                    firstView()
                        .tag(0)

                    secondView()
                        .tag(1)
                }
                .tabViewStyle(PageTabViewStyle())
                .ignoresSafeArea()
                .background(.white)
                .onAppear {
                    setupAppearance()
                }
    }
    
    

    func setupAppearance() {
        UIPageControl.appearance().currentPageIndicatorTintColor = UIColor(.clear)
        UIPageControl.appearance().pageIndicatorTintColor = UIColor(.clear)
      }
    
    //MARK: первый слайд онбординга
    private func firstView() -> some View {
        ZStack {
            LinearGradient(
                colors: [.yellow, .orange],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Любой простой текст или иллюстрация")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .bold))
                    .multilineTextAlignment(.center)
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        currentPage += 1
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
                }
            }
            .padding()
            
        }
    }

    //MARK: второй слайд онбординга
    private func secondView() -> some View {
        ZStack {
            LinearGradient(
                colors: [.yellow, .orange],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Второй Любой простой текст или иллюстрация")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .bold))
                    .multilineTextAlignment(.center)
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showOnboarding = false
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
                }
            }
            .padding()
            
        }
    }
    
        
}

#Preview {
    OnboardingView()
}
