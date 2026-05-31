# AI Recipe Assistant Setup Instructions

## Overview
The CookingWithJoy app now includes an AI-powered recipe assistant that can suggest recipes based on available ingredients using Groq AI.

## Features Added
- 🤖 **AI Chat Interface**: Interactive chat with Groq AI for recipe suggestions
- 🍳 **Ingredient-Based Recipes**: Tell the AI what ingredients you have, get recipe suggestions
- 📱 **Modern UI**: Clean, intuitive chat interface with recipe cards
- 🔧 **Easy Setup**: Simple configuration process

## Setup Instructions

### 1. Get Groq AI API Access
1. Visit [console.groq.com](https://console.groq.com)
2. Sign up for an account
3. Navigate to the API Keys section
4. Generate your API key

### 2. Configure the App
1. Open `AIService/APIConfiguration.swift`
2. Replace `"YOUR_GROQ_API_KEY_HERE"` with your actual API key:
   ```swift
   static let groqAPIKey = "your-actual-api-key-here"
   ```

### 3. Build and Run
1. Build the project in Xcode
2. Run the app on your device or simulator
3. Navigate to the "Add" tab
4. Tap the "AI Assistant" button to start chatting!

## How to Use

### Using the AI Assistant
1. Open the app and go to the "Add" tab
2. Tap the blue "AI Assistant" button
3. Tell the AI what ingredients you have available
4. The AI will suggest 2-3 recipes with:
   - Recipe name and description
   - Complete ingredient list
   - Step-by-step instructions
   - Cooking time and difficulty
   - Number of servings

### Example Conversations
- "I have chicken, rice, and vegetables. What can I make?"
- "I only have eggs, cheese, and bread. Any ideas?"
- "I want something healthy with tomatoes and spinach"

## Technical Details

### Files Added
- `AIService/GrokAIService.swift` - Core AI service and data models
- `AIService/AIChatView.swift` - Chat interface and recipe display
- `AIService/APIConfiguration.swift` - API configuration management

### Files Modified
- `HomeScreenView/AddRecipeView.swift` - Added AI chat option

### API Integration
- Uses Groq AI's OpenAI-compatible chat completions endpoint
- Structured prompts for recipe generation
- JSON parsing for recipe data
- Error handling and user feedback

## Troubleshooting

### Common Issues
1. **"AI Assistant is not configured"**: Make sure you've set your API key in `APIConfiguration.swift`
2. **Network errors**: Check your internet connection and API key validity
3. **No response**: Verify your API key has sufficient credits/permissions

### API Key Security
- Never commit your API key to version control
- Consider using environment variables for production
- The current setup is for development/testing purposes

## Groq AI Benefits
- **Fast Inference**: Groq provides extremely fast AI model inference
- **OpenAI Compatible**: Easy integration with existing OpenAI-style code
- **Cost Effective**: Competitive pricing for AI API usage
- **Reliable**: High uptime and consistent performance

## Future Enhancements
- Save AI-generated recipes to user's collection
- Recipe rating and feedback system
- Dietary preference integration
- Image generation for recipes
- Voice input for ingredients

## Support
If you encounter any issues:
1. Check the API key configuration
2. Verify internet connectivity
3. Review the console logs for error messages
4. Ensure you have valid Grok AI API access
