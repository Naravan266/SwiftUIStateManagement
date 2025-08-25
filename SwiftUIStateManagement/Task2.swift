//
//  Task2.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

struct Task2: View {
    @State var isToggleOn = false
    var body: some View {
        VStack (spacing: 20) {
            Toggle("Show greeting", isOn: $isToggleOn)
                .toggleStyle(.switch)
                .padding()
                .background(.regularMaterial)
                .cornerRadius(12)
            
            if isToggleOn {
                Text("Hello, SwiftUI!")
                    .font(.title2)
                    .fontWeight(.medium)
                    .foregroundStyle(.indigo)
                    .transition(.scale)
            }
        }
        .padding()
        .animation(.spring(duration: 0.3), value: isToggleOn)
        .frame(width: .infinity, height: .infinity)
        .background(Color(.systemBackground))
    }
}
#Preview {
    Task2()
}
