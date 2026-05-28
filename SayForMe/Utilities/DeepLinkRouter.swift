//
//  DeepLinkRouter.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/29/25.
//

import Foundation

class DeepLinkRouter: ObservableObject {
    static let shared = DeepLinkRouter()
    
    @Published var triggeredMessage: String? = nil
    @Published var triggeredCategory: String? = nil
}
