//
//  HomeRecipesView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI

struct HomeRecipesView: View {
    @State private var selectedFood: String? = nil
    @State private var searchText: String = ""

    var body: some View {
        VStack(alignment: .leading) {
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.black, lineWidth: 1)
                    .frame(height: 40)
                
                HStack {
                    TextField("Search", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .padding(.horizontal)
                    
                    Image("Search")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .padding(.trailing, 10)
                }
            }
            .padding(.horizontal)
            .padding(.top)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(Foods) { category in
                        Button(action: {
                            selectedFood = category.name
                        }) {
                            VStack {
                                Image(category.image)
                                    .resizable()
                                    .frame(width: 100, height: 100)
                                Text(category.name)
                                    .font(.headline)
                            }
                        }
                        .buttonStyle(.plain)
                        .padding(.vertical, 4)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
            }
            Text("Recipes")
                .font(.title)
                .padding(.horizontal)
                .padding(.top)
            ScrollView {
                if filteredRecipes.isEmpty {
                    Text("No recipes found.")
                        .foregroundColor(.gray)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(filteredRecipes) { recipe in
                            RecipeCardView(recipe: recipe)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical)
                }
            }
            .navigationBarBackButtonHidden(true)
        }
    }
    var filteredRecipes: [MockRecipe] {
        mockRecipes.filter { recipe in
            let matchesCategory = selectedFood == nil || selectedFood == "All Meal" || recipe.category == selectedFood
            let matchesSearch = searchText.isEmpty || recipe.name.localizedCaseInsensitiveContains(searchText)
            return matchesCategory && matchesSearch
        }
    }
}
struct RecipeCardView: View {
    let recipe: MockRecipe
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(recipe.name)
                .font(.headline)
                .foregroundColor(.primary)
            Text(recipe.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(3)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(UIColor.systemBackground))
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
        )
    }
}
struct Food: Identifiable {
    let id = UUID()
    let name: String
    let image: String
}

let Foods = [
    Food(name: "All Meal", image: "AllMeal"),
    Food(name:"Breakfast" ,image: "Breakfast"),
    Food(name: "Lunch", image:  "Lunch"),
    Food(name: "Dinner", image: "Dinner"),
    Food(name: "Side Dish", image: "Sidedish"),
    Food(name: "Dessert", image: "Dessert")
]

struct MockRecipe: Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let category: String
    let description: String
}

let mockRecipes = [
    MockRecipe(name: "Pancakes:", type: "All", category: "Breakfast", description: "Fluffy homemade pancakes with maple syrup."),
    MockRecipe(name: "Avocado Toast:", type: "All", category: "Breakfast", description: "Toasted bread topped with smashed avocado."),
    MockRecipe(name: "Caesar Salad:", type: "All", category: "Lunch", description: "Crisp romaine with creamy Caesar dressing."),
    MockRecipe(name: "Grilled Cheese Sandwich:", type: "All", category: "Lunch", description: "Golden toasted bread with melted cheese."),
    MockRecipe(name: "Spaghetti Bolognese:", type: "All", category: "Dinner", description: "Classic Italian pasta with meat sauce."),
    MockRecipe(name: "Roast Chicken:", type: "All", category: "Dinner", description: "Juicy roast chicken with herbs."),
    MockRecipe(name: "Garlic Mashed Potatoes:", type: "All", category: "Side Dish", description: "Creamy potatoes with roasted garlic."),
    MockRecipe(name: "Steamed Vegetables:", type: "All", category: "Side Dish", description: "Mixed seasonal veggies lightly steamed."),
    MockRecipe(name: "Chocolate Cake:", type: "All", category: "Dessert", description: "Rich and moist chocolate layer cake."),
    MockRecipe(name: "Apple Pie:", type: "All", category: "Dessert", description: "Traditional apple pie with cinnamon."),
    MockRecipe(name: "Omelette:", type: "All", category: "Breakfast", description: "Fluffy eggs with veggies and cheese."),
    MockRecipe(name: "Chicken Wrap:", type: "All", category: "Lunch", description: "Grilled chicken with fresh veggies wrapped."),
    MockRecipe(name: "Beef Stir Fry:", type: "All", category: "Dinner", description: "Tender beef with mixed stir fry vegetables."),
    MockRecipe(name: "Coleslaw:", type: "All", category: "Side Dish", description: "Crunchy cabbage salad with creamy dressing."),
    MockRecipe(name: "Fruit Salad:", type: "All", category: "Dessert", description: "Fresh mixed fruits with a honey drizzle."),
    MockRecipe(name: "French Toast:", type: "All", category: "Breakfast", description: "Bread soaked in egg batter, fried golden."),
    MockRecipe(name: "BLT Sandwich:", type: "All", category: "Lunch", description: "Bacon, lettuce, and tomato sandwich."),
    MockRecipe(name: "Grilled Salmon:", type: "All", category: "Dinner", description: "Salmon fillet with lemon and herbs."),
    MockRecipe(name: "Macaroni and Cheese:", type: "All", category: "Side Dish", description: "Creamy baked macaroni with cheese."),
    MockRecipe(name: "Cheesecake:", type: "All", category: "Dessert", description: "Smooth and creamy classic cheesecake.")
]



#Preview {
    HomeRecipesView()
}
