//
//  AddRecipe.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/02/02.
//
import SwiftUI

struct AddRecipe: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewmodel: AddRecipeViewModel
    @State private var showError = false
    
    init(viewmodel: AddRecipeViewModel) {
        self._viewmodel = StateObject (wrappedValue: viewmodel)
    }
    
    var body: some View {
        NavigationView {
            Form {
                TextField("Recipe Name: ", text: $viewmodel.recipeTitle)
                    .disableAutocorrection(true)
                TextField("Recipe description: ", text: $viewmodel.recipeDescription )
                    .disableAutocorrection(true)
                TextField("Ingridents", text: $viewmodel.recipeIngridents)
                    .disableAutocorrection(true)
                TextField("How to cook?:", text: $viewmodel.recipeInstructions)
                    .disableAutocorrection(true)
            }.navigationTitle("Add Recipe")
                .toolbar {
                    ToolbarItem(placement: .confirmationAction)
                    {
                        Button("Save") {
                            viewmodel.addRecipe()
                            if viewmodel.errorMessage == nil {
                                dismiss()
                            } else {
                                showError = true
                            }
                        }
                    }
                    ToolbarItem(placement: .cancellationAction){
                        Button("Cancel"){
                            dismiss()
                        }
                    }
                }
                .alert("Couldn’t save recipe", isPresented: $showError) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text(viewmodel.errorMessage ?? "Please try again.")
                }
        }
    }
}
