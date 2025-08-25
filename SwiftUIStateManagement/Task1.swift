//
//  Task1.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

struct Task1: View {
    @State var counter = 0
    
    var body: some View {
        HStack {
            Text("Counter: \(counter)")
            Button("+1") {
                counter += 1
            }
            .padding()
        }
    }
}

#Preview {
    Task1()
}
