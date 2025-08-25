//
//  Task6.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

struct SettingItem: Identifiable {
    let id = UUID()
    var name: String
    var isEnabled: Bool
}

struct Task6: View {
    
    @State var settings = [
        SettingItem(name: "Dark Mode", isEnabled: false),
        SettingItem(name: "Notifications", isEnabled: true),
        SettingItem(name: "Auto-Save", isEnabled: false),
        SettingItem(name: "Location Services", isEnabled: true)
    ]
    var body: some View {
        NavigationView {
            List {
                ForEach($settings) { $setting in
                    Toggle(setting.name, isOn: $setting.isEnabled)
                        .tint(.blue)
                }
            }
            .navigationTitle("App Settings")
        }
    }
}

#Preview {
    Task6()
}
