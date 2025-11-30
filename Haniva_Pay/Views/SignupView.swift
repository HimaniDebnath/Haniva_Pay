import SwiftUI

struct SignupView: View {

    @EnvironmentObject var appState: AppState      // REQUIRED
    @EnvironmentObject var nav: NavigationManager  // Recommended for navigation

    @Environment(\.dismiss) var dismiss

    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isSecure = true

    var body: some View {
        ZStack {

            // Background Gradient
            LinearGradient(
                colors: [
                    Color(red: 110/255, green: 55/255, blue: 255/255),
                    Color(red: 155/255, green: 90/255, blue: 255/255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {

                Text("Create Account")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .padding(.top, 40)

                // MARK: - Input Fields
                VStack(spacing: 18) {

                    // Email
                    field(title: "Email", text: $email)

                    // Password
                    secureField(title: "Password", text: $password)

                    // Confirm Password
                    secureField(title: "Confirm Password", text: $confirmPassword)
                }
                .padding(.horizontal, 30)

                // MARK: - SIGNUP BUTTON
                Button(action: signupUser) {
                    Text("Sign Up")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 170/255, green: 90/255, blue: 255/255),
                                    Color(red: 110/255, green: 55/255, blue: 255/255)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                        .shadow(color: .purple.opacity(0.3), radius: 12, y: 5)
                }
                .padding(.horizontal, 30)

                // Back to Login
                Button {
                    dismiss()   // Go back
                } label: {
                    Text("Already have an account? Login")
                        .foregroundColor(.white.opacity(0.85))
                }

                Spacer()
            }
        }
    }

    // MARK: - Signup Action
    func signupUser() {
        // Later you can add backend API call here

        // For now: Create account & login
        appState.login(email: email, password: password)
    }

    // MARK: - Reusable TextField
    private func field(title: String, text: Binding<String>) -> some View {
        ZStack(alignment: .leading) {
            if text.wrappedValue.isEmpty {
                Text(title)
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.leading, 16)
            }

            TextField("", text: text)
                .foregroundColor(.white)
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.never)
                .padding()
        }
        .background(Color.white.opacity(0.20))
        .cornerRadius(12)
    }

    // MARK: - SecureField Component
    private func secureField(title: String, text: Binding<String>) -> some View {
        ZStack(alignment: .leading) {
            if text.wrappedValue.isEmpty {
                Text(title)
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.leading, 16)
            }

            SecureField("", text: text)
                .foregroundColor(.white)
                .padding()
        }
        .background(Color.white.opacity(0.15))
        .cornerRadius(12)
    }
}
