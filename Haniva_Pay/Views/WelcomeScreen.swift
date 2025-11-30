import SwiftUI

struct WelcomeScreen: View {

    @State private var animate = false      // Controls fade + offset
    @State private var scaleIn = 0.85       // Controls outward zoom

    var body: some View {

        ZStack {

            // MARK: - BACKGROUND GRADIENT
            LinearGradient(
                colors: [
                    Color(red: 110/255, green: 55/255, blue: 255/255),
                    Color(red: 155/255, green: 90/255, blue: 255/255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack {

                Spacer()

                // MARK: - LOGO (OPTIONAL)
                Image("haniva_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 140, height: 140)
                    .clipShape(Circle())
                    .shadow(color: Color.white.opacity(0.6), radius: 6, x: -3, y: -3)
                    .shadow(color: Color.black.opacity(0.25), radius: 10, x: 4, y: 4)
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.25), lineWidth: 2)
                    )
                    .scaleEffect(animate ? 1.05 : 1.0)
                    .animation(.easeInOut(duration: 2).repeatForever(), value: animate)

                Spacer().frame(height: 20)

                // MARK: - TITLE
                VStack(spacing: 10) {

                    Text("Welcome to")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .opacity(animate ? 1 : 0)
                        .offset(y: animate ? 0 : 15)

                    Text("Haniva Pay")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                        .scaleEffect(animate ? 1 : 0.6)
                        .opacity(animate ? 1 : 0)
                }
                .animation(.easeOut(duration: 1), value: animate)

                Spacer()

                // MARK: - GET STARTED BUTTON
                NavigationLink(destination: LoginView()) {
                    Text("Get Started")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 280, height: 52)
                        .background(Color.white.opacity(0.22))
                        .cornerRadius(14)
                        .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
                        .scaleEffect(animate ? 1 : 0.8)
                        .opacity(animate ? 1 : 0)
                }
                .padding(.bottom, 80)
            }
            .scaleEffect(scaleIn)
            .onAppear {

                // MARK: - UI ANIMATIONS
                withAnimation(.easeOut(duration: 1)) {
                    self.scaleIn = 1.0
                }
                animate = true

                // MARK: - BACKEND HEALTH CHECK
                NetworkManager.shared.healthCheck { result in
                    switch result {
                    case .success:
                        print("Backend is working!")
                    case .failure(let error):
                        print("Health check failed:", error)
                    }
                }
            }
        }
    }
}

#Preview {
    WelcomeScreen()
}
