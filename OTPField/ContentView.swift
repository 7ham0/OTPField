//
//  ContentView.swift
//  OTPField
//
//  Created by Giorgi Shamugia on 06.03.25.
//

import SwiftUI

struct ContentView: View {
    @State private var otp: [String] = Array(repeating: "", count: 4)
    @FocusState private var focusedIndex: Int?

    var body: some View {
        HStack(spacing: 10) {
            ForEach(0..<4, id: \.self) { index in
                TextField("", text: $otp[index])
                    .font(.title)
                    .frame(width: 52, height: 74)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    .multilineTextAlignment(.center)
                    .keyboardType(.numberPad)
                    .focused($focusedIndex, equals: index)
                    .onChange(of: otp[index]) { oldValue, newValue in
                        guard focusedIndex == index else { return }
                        if newValue == "" && index > 0 {
                            
                            focusedIndex = index - 1
                        } else if newValue.count > 1 {
                            
                            let endIndex = index + newValue.count
                            if endIndex <= otp.endIndex {
                                otp.replaceSubrange(index..<endIndex, with: newValue.map { String($0) })
                                focusedIndex = endIndex - 1
                            } else {
                                otp[index] = String(newValue[newValue.startIndex])
                            }
                        }
                    }
            }
        }
        .onAppear {
            focusedIndex = 0
        }
    }
}

#Preview {
    ContentView()
}
