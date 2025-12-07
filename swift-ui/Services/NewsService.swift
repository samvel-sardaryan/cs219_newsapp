import Foundation

class NewsService {
    
    private let apiKey = "YOUR_API_KEY_HERE"
    
    func fetchTopHeadlines() async throws -> [Article] {
        let urlString = "https://newsapi.org/v2/top-headlines?country=us&apiKey=\(apiKey)"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let response = try JSONDecoder().decode(NewsResponse.self, from: data)

        return response.articles
    }
}

struct NewsResponse: Codable {
    let articles: [Article]
}
