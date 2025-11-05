//
//  NetWork.swift
//  GraphQL
//
//  Created by Jin Zhang on 11/5/25.
//

import Apollo
import Foundation

class Network {
    static let shared = Network()
    
    private(set) lazy var apollo = ApolloClient(url: URL(string: "https://graphqlplaceholder.vercel.app/graphql")!)
}
