//
//  Task5.swift
//  SwiftUIStateManagement
//
//  Created by Naira on 17.08.2025.
//

import SwiftUI

@Observable
class FormModel {
    var username: String = ""
    
    var isUsernameValid: Bool {
        !username.trimmingCharacters(in: .whitespaces).isEmpty
    }
}

struct Task5: View {
    @State private var formModel = FormModel()
    
    var body: some View {
        Form {
            Section {
                TextField("Username", text: $formModel.username)
                    .autocapitalization(.none)
                    .autocorrectionDisabled(true)
            }
            
            Section {
                Button("Submit") {
                    handleSubmission()
                }
                .disabled(!formModel.isUsernameValid)
            }
        }
    }
    
    private func handleSubmission() {
        print("Submitting username: \(formModel.username)")
        // Add your submission logic here
    }
}

#Preview {
    Task5()
}
