import SwiftUI

struct ProfileScreen: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 90))
                    .foregroundStyle(.blue)

                VStack(spacing: 6) {
                    Text("Peter Pineda")
                        .font(.title2)
                        .bold()

                    Text("Verified Block Member")
                        .font(.subheadline)
                        .foregroundStyle(.green)
                }

                VStack(spacing: 16) {
                    ProfileRow(icon: "house.fill", title: "Neighborhood", value: "South Pasadena")
                    ProfileRow(icon: "mappin.and.ellipse", title: "Block", value: "Mission Street Area")
                    ProfileRow(icon: "shield.checkered", title: "Status", value: "Verified")
                }
                .padding()
                .background(Color(.systemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Spacer()
            }
            .padding()
            .navigationTitle("Profile")
        }
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(.blue)
                .frame(width: 28)

            Text(title)

            Spacer()

            Text(value)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ProfileScreen()
}
