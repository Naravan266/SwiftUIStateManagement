//
//  Task3.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

struct Task3: View {
    @State private var isToggledOn = false
    
    var body: some View {
        NavigationStack {
            List {
                NavigationLink {
                    ChildView(isToggledOn: $isToggledOn)
                } label: {
                    Label("Child View", systemImage: "arrow.right")
                        .font(.headline)
                        .foregroundColor(.indigo)
                }
                
                Toggle("Parent Toggle", isOn: $isToggledOn)
                    .toggleStyle(.switch)
            }
            .navigationTitle("Toggle Sync")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ChildView: View {
    @Binding var isToggledOn: Bool
    
    var body: some View {
        Form {
            Toggle("Child Toggle", isOn: $isToggledOn)
                .toggleStyle(.switch)
                .tint(.indigo)
            
            Text("Current state: \(isToggledOn ? "ON" : "OFF")")
                .foregroundColor(isToggledOn ? .green : .secondary)
                .font(.callout)
                .padding(.top, 8)
        }
        .navigationTitle("Child View")
    }
}

#Preview {
    Task3()
}
