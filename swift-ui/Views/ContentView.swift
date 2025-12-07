import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = NewsViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.articles) { article in
                ArticleRowView(article: article)
            }
            .navigationTitle("Top Headlines")
            .task {
                await viewModel.loadNews()
            }
        }
    }
}
