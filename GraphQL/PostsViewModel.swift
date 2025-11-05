//
//  PostsViewModel.swift
//  GraphQL
//
//  Created by Jin Zhang on 11/5/25.
//

import Foundation
import Apollo
import PostsAPI

@MainActor
class PostsViewModel: ObservableObject {
    @Published var posts: [GetPostsQuery.Data.Post] = []
    @Published var isLoading = false
    @Published var page = 1
    private let limit = 10

    func fetchPosts(reset: Bool = false) async {
        guard !isLoading else { return }
        isLoading = true

        if reset {
            page = 1
            posts.removeAll()
        }

        do {
            let result = try await Network.shared.apollo.fetch(
                query: GetPostsQuery()
            )
            
            if let data = result.data?.posts?.compactMap({ $0 }) {
                posts.append(contentsOf: data)
                page += 1
            }
        } catch {
            print("Error fetching posts:", error)
        }

        isLoading = false
    }
}
