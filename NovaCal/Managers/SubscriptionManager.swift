import Foundation
import RevenueCat
import RevenueCatUI

@MainActor
class SubscriptionManager: ObservableObject {
    @Published var isPro: Bool = false
    @Published var offerings: Offerings?
    @Published var customerInfo: CustomerInfo?

    // Replace with your actual RevenueCat public SDK key (starts with rc_...)
    private let apiKey = "your_revenuecat_public_key_here"

    init() {
        configureRevenueCat()
    }

    private func configureRevenueCat() {
        Purchases.logLevel = .debug
        Purchases.configure(withAPIKey: apiKey)

        Task {
            await updateCustomerInfo()
            await fetchOfferings()
        }
    }

    func updateCustomerInfo() async {
        do {
            let info = try await Purchases.shared.customerInfo()
            self.customerInfo = info
            self.isPro = info.entitlements.active["pro"] != nil
        } catch {
            print("Error fetching customer info: \(error)")
        }
    }

    func fetchOfferings() async {
        do {
            self.offerings = try await Purchases.shared.offerings()
        } catch {
            print("Error fetching offerings: \(error)")
        }
    }

    func purchase(package: Package) async -> Bool {
        do {
            let result = try await Purchases.shared.purchase(package: package)
            self.customerInfo = result.customerInfo
            self.isPro = result.customerInfo.entitlements.active["pro"] != nil
            return true
        } catch {
            print("Purchase failed: \(error)")
            return false
        }
    }

    func restorePurchases() async -> Bool {
        do {
            let info = try await Purchases.shared.restorePurchases()
            self.customerInfo = info
            self.isPro = info.entitlements.active["pro"] != nil
            return true
        } catch {
            print("Restore failed: \(error)")
            return false
        }
    }
}
