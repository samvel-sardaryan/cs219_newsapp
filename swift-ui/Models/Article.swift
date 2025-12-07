import Foundation

struct Article: Identifiable, Codable {
    let id = UUID()
    let title: String?
    let description: String?
    let urlToImage: String?
    let author: String?
    let source: Source?

    struct Source: Codable {
        let name: String?
    }
}
