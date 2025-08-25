//
//  Task4.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

struct Task4: View {
    @Bindable var userProfile = UserProfile()
    var body: some View {
        Form {
            Section {
                TextField("Name", text: $userProfile.name)
                    .textFieldStyle(.roundedBorder)
                
                TextField("Email", text: $userProfile.email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }
            
            Section(header: Text("Current values")) {
                Text("Name: \(userProfile.name)")
                Text("Email: \(userProfile.email)")
            }
        }
        .navigationTitle("Edit profile")
    }
}


@Observable class UserProfile {
    var name: String
    var email: String
    
    init(name: String = "", email: String = "") {
        self.name = name
        self.email = email
    }
}

#Preview {
    Task4(userProfile: UserProfile())
}
