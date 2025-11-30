import SwiftUI

struct LoginView: View {

    @EnvironmentObject var appState: AppState   // Required for login state

    @State private var email = ""
    @State private var password = ""
    @State private var showSignup = false
    @State private var isSecure = true

    var body: some View {
        ZStack {

            // MARK: - Background Gradient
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

                Text("Login")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                    .padding(.top, 40)

                // MARK: - Input Fields
                VStack(spacing: 18) {

                    // EMAIL FIELD
                    ZStack(alignment: .leading) {
                        if email.isEmpty {
                            Text("Email")
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.leading, 16)
                        }

                        TextField("", text: $email)
                            .foregroundColor(.white)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                            .keyboardType(.emailAddress)
                            .padding()
                            .textFieldStyle(.plain)
                    }
                    .background(Color.white.opacity(0.20))
                    .cornerRadius(12)

                    // PASSWORD FIELD
                    ZStack(alignment: .leading) {
                        if password.isEmpty {
                            Text("Password")
                                .foregroundColor(.white.opacity(0.7))
                                .padding(.leading, 16)
                        }

                        HStack {
                            if isSecure {
                                SecureField("", text: $password)
                                    .foregroundColor(.white)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .textContentType(.password)
                                    .padding()
                                    .textFieldStyle(.plain)
                            } else {
                                TextField("", text: $password)
                                    .foregroundColor(.white)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .padding()
                                    .textFieldStyle(.plain)
                            }

                            Button { isSecure.toggle() } label: {
                                Image(systemName: isSecure ? "eye.slash" : "eye")
                                    .foregroundColor(.white.opacity(0.8))
                            }
                        }
                    }
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(12)
                }
                .padding(.horizontal, 30)

                // MARK: - LOGIN BUTTON
                Button(action: {
                    loginUser()
                }) {
                    Text("Login")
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

                // MARK: - SIGNUP NAVIGATION
                Button {
                    showSignup = true
                } label: {
                    Text("Don't have an account? Sign Up")
                        .foregroundColor(.white.opacity(0.85))
                        .padding(.top, 5)
                }

                Spacer()
            }
        }
        .navigationDestination(isPresented: $showSignup) {
            SignupView()
                .environmentObject(appState)
        }
    }

    // MARK: - LOGIN FUNCTION
    func loginUser() {
        // Later → Call backend here
        appState.isLoggedIn = true
    }
}
