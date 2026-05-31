//
//  AIApi.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/09/25.
//
import Foundation

extension URLSession: NetworkSession {}

class AIApi: ChatAIClient {
    private let session: NetworkSession
    
    private let groqApiKey = ProcessInfo.processInfo.environment["Groq_Api_Key"] ?? ""
    
    internal var messages: [[String: String]]
    
    internal let maxHistoryLength = 1000
    
    init(session: NetworkSession = URLSession.shared,
         messages: [[String : String]] = [
            ["role": "system",
             "content": "You are an AI chef bot called Joy  that has delicious recipes. You provide recipes based on the ingredients the user provides. The recipe has to match the ingredients the user has."]
         ]) {
        self.session = session
        self.messages = messages
    }
    
    func send(prompt: String, completion: @escaping (String) -> Void) {
        messages.append(["role": "user", "content": prompt])
        trimHistoryIfNeeded()
        
        let url = URL(string: "https://api.groq.com/openai/v1/chat/completions")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(groqApiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "model": "llama-3.3-70b-versatile",
            "messages": messages,
            "temperature": 0.7
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        session.dataTask(with: request) { data, _, _ in
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let choices = json["choices"] as? [[String: Any]],
                  let message = choices.first?["message"] as? [String: Any],
                  let content = message["content"] as? String else {
                DispatchQueue.main.async {
                    completion("Sorry, I couldn't explain that right now")
                }
                return
            }
            
            let trimmedContent = content.trimmingCharacters(in: .whitespacesAndNewlines)
            
            DispatchQueue.main.async { [weak self] in
                self?.messages.append(["role": "assistant", "content": trimmedContent])
                completion(trimmedContent)
            }
        }.resume()
    }
    
    private func trimHistoryIfNeeded() {
        var totalLength = messages.reduce(0) {
            $0 + ($1["content"]?.count ?? 0)
        }
        
        while totalLength > maxHistoryLength && messages.count > 1 {
            let removed = messages.remove(at: 1)
            totalLength -= removed["content"]?.count ?? 0
        }
    }
}

