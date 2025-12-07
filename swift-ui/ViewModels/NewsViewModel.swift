import Foundation

@MainActor
class NewsViewModel: ObservableObject {

    @Published var articles: [Article] = []
    private let service = NewsService()

    func loadNews() async {
        do {
            articles = try await service.fetchTopHeadlines()
        } catch {
            print("Error: \(error)")
        }
    }
}
