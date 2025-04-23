//
//  OTPViewModel.swift
//  OTPField
//
//  Created by Giorgi Shamugia on 23.04.25.
//


import Combine
import SwiftUI

class OTPViewModel: ObservableObject {
    @Published var isError: Bool = false
    let maxCharacters: Int
    
    init(maxCharacters: Int = 4, isError: Bool = false) {
        self.maxCharacters = maxCharacters
        self.isError = isError
    }
}