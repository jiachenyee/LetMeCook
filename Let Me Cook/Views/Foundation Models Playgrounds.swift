//
//  Foundation Models Playgrounds.swift
//  Let Me Cook
//
//  Created by tinkertanker on 8/9/25.
//

import Foundation
import Playgrounds
import FoundationModels

#Playground {
    let session = LanguageModelSession()
    
    let response = try await session.respond(to: "Hello! How are you?")
    
    print(response.content)
}
