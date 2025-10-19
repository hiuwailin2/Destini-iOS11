import SwiftUI

struct JobsView: View {
    var body: some View {
        List {
            Section {
                Text("Explore jobs")
                    .font(.headline)
                    .padding(.vertical)
                Text("Placeholder content")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Jobs")
    }
}

struct JobsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            JobsView()
        }
    }
}
