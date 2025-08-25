//
//  Task7.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 18.08.2025.
//
import SwiftUI

@Observable class Counter {
    var value: Int = 0
    
    func increment() {
        value += 1
    }
}

struct Task7: View {
    @State private var counter = Counter()
    
    var body: some View {
        VStack(spacing: 40) {
            Text("Shared Counter Demo")
                .font(.title)
                .padding()
            
            CounterView(title: "View 1", counter: counter)
            CounterView(title: "View 2", counter: counter)
            
            Text("Both views show the same counter value")
                .font(.footnote)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct CounterView: View {
    let title: String
    var counter: Counter
    
    var body: some View {
        VStack(spacing: 15) {
            Text(title)
                .font(.headline)
            
            Text("Count: \(counter.value)")
                .font(.system(size: 24, weight: .bold))
            
            Button(action: counter.increment) {
                Text("Increment")
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }
}

#Preview {
    Task7()
}
