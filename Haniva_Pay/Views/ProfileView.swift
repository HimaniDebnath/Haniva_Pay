import SwiftUI

struct ProfileView: View {
    @StateObject var vm = ProfileViewModel()

    var body: some View {
        VStack(spacing: 20) {

            Text("Profile")
                .font(.largeTitle)
                .bold()

            VStack(alignment: .leading, spacing: 10) {
                Text("Name: \(vm.username)")
                Text("Email: \(vm.email)")
                Text("Member since: \(vm.joinedDate)")
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
            .padding(.horizontal)

            Spacer()
        }
        .onAppear {
            vm.loadUserProfile()
        }
    }
}
