//
//  SwiftUIStateManagementApp.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

@main
struct SwiftUIStateManagementApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                List {
                    NavigationLink("Task1", destination: Task1())
                    NavigationLink("Task2", destination: Task2())
                    NavigationLink("Task3", destination: Task3())
                    NavigationLink("Task4", destination: Task4())
                    NavigationLink("Task5", destination: Task5())
                    NavigationLink("Task6", destination: Task6())
                    NavigationLink("Task7", destination: Task7())
                }
            }
        }
    }
}
