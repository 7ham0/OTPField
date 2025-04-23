//
//  OTPFieldApp.swift
//  OTPField
//
//  Created by Giorgi Shamugia on 06.03.25.
//

import SwiftUI

@main
struct OTPFieldApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: OTPViewModel(maxCharacters: 6, isError: false))
        }
    }
}
