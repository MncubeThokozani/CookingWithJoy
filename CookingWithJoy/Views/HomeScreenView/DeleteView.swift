//
//  DeleteView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/02/02.
//

import SwiftUI

struct DeleteView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel: DeleteRecipeViewModel

    @State private var showConfirmDelete = false
    @State private var showError = false

    init(viewModel: DeleteRecipeViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Delete recipe?")
                    .font(.title2)
                    .fontWeight(.semibold)

                VStack(alignment: .leading, spacing: 6) {
                    Text(viewModel.recipe.title.isEmpty ? "Untitled recipe" : viewModel.recipe.title)
                        .font(.headline)
                    if !viewModel.recipe.recipeDescription.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        Text(viewModel.recipe.recipeDescription)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .lineLimit(4)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(UIColor.secondarySystemBackground))
                )

                Text("This action can’t be undone.")
                    .font(.footnote)
                    .foregroundColor(.secondary)

                Spacer()

                Button(role: .destructive) {
                    showConfirmDelete = true
                } label: {
                    Text("Delete Recipe")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Delete")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .alert("Delete recipe?", isPresented: $showConfirmDelete) {
                Button("Delete", role: .destructive) {
                    viewModel.deleteRecipe()
                    if viewModel.errorMessage.isEmpty {
                        dismiss()
                    } else {
                        showError = true
                    }
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("“\(viewModel.recipe.title.isEmpty ? "Untitled recipe" : viewModel.recipe.title)” will be permanently deleted.")
            }
            .alert("Couldn’t delete recipe", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.errorMessage.isEmpty ? "Please try again." : viewModel.errorMessage)
            }
        }
    }
}

