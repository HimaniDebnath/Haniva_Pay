import SwiftUI

@main
struct Haniva_PayApp: App {

    @StateObject var appState = AppState()
    @StateObject var nav = NavigationManager()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                if appState.isLoggedIn {
                    DashboardView()
                } else {
                    WelcomeScreen()
                }
            }
            .environmentObject(appState)   // REQUIRED
            .environmentObject(nav)        // REQUIRED
        }
    }
}
