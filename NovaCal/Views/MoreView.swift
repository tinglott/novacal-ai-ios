import SwiftUI
import RevenueCatUI

struct MoreView: View {
    @ObservedObject var subscriptionManager: SubscriptionManager
    @State private var showPaywall = false

    var body: some View {
        NavigationStack {
            List {
                Section("Account") {
                    HStack {
                        Text("Pro Status")
                        Spacer()
                        Text(subscriptionManager.isPro ? "Active ✅" : "Free")
                            .foregroundStyle(subscriptionManager.isPro ? .green : .orange)
                    }
                }

                Section("Upgrade") {
                    if !subscriptionManager.isPro {
                        Button("Upgrade to Pro") {
                            showPaywall = true
                        }
                        .foregroundStyle(.blue)
                    } else {
                        Text("Thank you for being Pro! 🎉")
                    }
                }

                Section("Purchases") {
                    Button("Restore Purchases") {
                        Task {
                            await subscriptionManager.restorePurchases()
                        }
                    }
                }
            }
            .navigationTitle("More")
            .sheet(isPresented: $showPaywall) {
                if let offerings = subscriptionManager.offerings {
                    PaywallView(offerings: offerings)
                } else {
                    ProgressView("Loading offerings...")
                        .padding()
                }
            }
        }
    }
}
