import SwiftUI

struct ContentView: View {
  @StateObject private var viewModel = PostsViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                // MARK: Filter Picker
                Picker("User Filter", selection: $viewModel.selectedUserId) {
                    Text("All").tag(Int?.none)
                    ForEach(1..<6) { id in
                        Text("User \(id)").tag(Int?(id))
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .onChange(of: viewModel.selectedUserId) { oldValue, newValue in
                    Task { await viewModel.load() }
                }
                // MARK: - Posts List
                List {
                    ForEach(viewModel.posts) { post in
                        Text("\(post.title)")
                    }
                }
                    
            }
            .navigationTitle("Posts Viewer")
        }
        // Initial load
        .task {
            await viewModel.load()
        }
    }
    
    
    

}

