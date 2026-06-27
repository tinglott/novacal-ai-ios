import SwiftUI

struct AIAssistantView: View {
    @ObservedObject var subscriptionManager: SubscriptionManager
    @State private var prompt = ""
    @State private var response = "Ask AI to schedule meetings, optimize your day, and more. (Pro feature)"

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextEditor(text: $prompt)
                    .frame(height: 120)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                    .padding(.horizontal)

                Button("Generate Schedule") {
                    if subscriptionManager.isPro {
                        // TODO: Wire to your AI API (xAI Grok, OpenAI, etc.)
                        response = "AI Suggestion: Block 2 hours for deep work at 10 AM."
                    } else {
                        response = "⭐ Upgrade to Pro to unlock AI scheduling!"
                    }
                }
                .buttonStyle(.borderedProminent)

                Text(response)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal)

                Spacer()
            }
            .padding(.top)
            .navigationTitle("AI Business Assistant")
        }
    }
}
