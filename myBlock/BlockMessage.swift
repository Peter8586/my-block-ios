//
//  BlockMessage.swift
//  myBlock
//
//  Created by Peter Pineda on 5/11/26.
//

import Foundation
import SwiftUI


import Foundation

struct BlockMessage: Identifiable {
    let id = UUID()
    let userName: String
    let message: String
    let time: String
    let category: String
}
