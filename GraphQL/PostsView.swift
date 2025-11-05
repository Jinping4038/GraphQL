//
//  PostsView.swift
//  GraphQL
//
//  Created by Jin Zhang on 11/4/25.
//

import SwiftUI
import PostsAPI

struct PostsView: View {
    @StateObject private var viewModel = PostsViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.posts, id: \.id) { post in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(post.title ?? "No Title")
                            .font(.headline)
                        Text(post.body ?? "No Content")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                    .onAppear {
                        // Pagination: load next page when last item appears
                        if post == viewModel.posts.last {
                            Task {
                                await viewModel.fetchPosts()
                            }
                        }
                    }
                }
                
                // Show loading indicator at bottom
                if viewModel.isLoading {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Posts")
            .refreshable {
                await viewModel.fetchPosts(reset: true)
            }
            .task {
                // Initial fetch
                await viewModel.fetchPosts()
            }
        }
    }
}
