//
//  OptionCard.swift
//  MSTTestApp
//
//  Created by Vladislav Andreev on 19.12.2025.
//

import Foundation
import SwiftUI

struct OptionCard: View {
    let title: String
    let subtitle: String
    let price: String
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                // Левый блок: заголовок + подзаголовок
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(size: 15))
                        .fontWeight(.bold)
                        .foregroundColor(isSelected ? .red : .black)

                    Text(subtitle)
                        .font(.system(size: 13))
                        .fontWeight(.regular)
                        .foregroundColor(.black.opacity(0.5))
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Вертикальная «палка»
                Rectangle()
                    .fill(Color.black.opacity(0.2))
                    .frame(width: 1, height: 34)

                // Правый блок: цена
                Text(price)
                    .font(.system(size: 15))
                    .fontWeight(.bold)
                    .foregroundColor(isSelected ? .red : .black)
                    .frame(minWidth: 0, alignment: .trailing)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(.white))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(isSelected ? .red : Color(.black).opacity(0.15),
                            lineWidth: isSelected ? 2 : 1)
            )
            .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}
