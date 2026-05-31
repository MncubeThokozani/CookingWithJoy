//
//  UpdateView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/02/02.
//

import RealmSwift
import SwiftUI

struct UpdateView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: UpdateRecipeViewModel
    @State private var showError = false
    
    init(viewModel: UpdateRecipeViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Recipe Name")) {
                    TextField("Recipe Name", text: $viewModel.recipeTitle)
                }
                Section(header: Text("Recipe Description")) {
                    TextField("Recipe Description", text: $viewModel.recipeDescription)
                }
                Section(header: Text("Ingridents")) {
                    TextField("Ingridents", text: $viewModel.recipeIngridents)
                }
                Section(header: Text("How to cook?")) {
                    TextField("How to cook?", text: $viewModel.recipeInstructions)
                }
            }
            .navigationTitle("Change Your Craft")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if viewModel.updateChanges() {
                            dismiss()
                        } else {
                            showError = true
                        }
                    }
                    .disabled(viewModel.recipeTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Couldn’t save changes", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.errorMessage.isEmpty ? "Please try again." : viewModel.errorMessage)
            }
        }
    }
}
