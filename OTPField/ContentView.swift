//
//  ContentView.swift
//  OTPField
//
//  Created by Giorgi Shamugia on 06.03.25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: OTPViewModel
    
    @State private var otpText: String = ""
    @FocusState private var isKeyboardShowing: Bool
    
    @State private var cursorIsVisible = true
    @State private var hiddenIndexes: [Int] = []
    
    var body: some View {
        VStack {
            HStack {
                ForEach(0..<viewModel.maxCharacters, id: \.self) { index in
                    OTPTextBox(index, isError: viewModel.isError)
                }
            }
            .background(content: {
                TextField("", text: $otpText.limit(viewModel.maxCharacters))
                    .keyboardType(.numberPad)
                    .textContentType(.oneTimeCode)
                    .frame(width: 1, height: 1)
                    .opacity(0.001)
                    .blendMode(.screen)
                    .focused($isKeyboardShowing)
            })
            .contentShape(Rectangle())
            .onTapGesture {
                isKeyboardShowing.toggle()
            }
            .onChange(of: otpText) { oldValue, newValue in
                if viewModel.isError {
                    otpText = ""
                } else if otpText.count > .zero {
                    viewModel.isError = false
                }
            }
        }
    }
    
    @ViewBuilder
    func OTPTextBox(_ index: Int, isError: Bool = false) -> some View {
        ZStack {
            if otpText.count > index {
                let startIndex = otpText.startIndex
                let charIndex = otpText.index(startIndex, offsetBy: index)
                let charToString = String(otpText[charIndex])
                
                if hiddenIndexes.contains(index) {
                    Rectangle()
                        .foregroundColor(.clear)
                        .frame(width: 8, height: 8)
                        .background(.black)
                        .cornerRadius(8)
                } else {
                    Text(charToString)
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                hiddenIndexes.append(index)
                            }
                        }
                }
            } else {
                Text(" ")
                    .onAppear {
                        if !hiddenIndexes.isEmpty {
                            hiddenIndexes.removeLast()
                        }
                    }
            }
        }
        .frame(width: 52, height: 74)
        .background {
            let status = (isKeyboardShowing && otpText.count == index)
            ZStack {
                if isError {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(.red, lineWidth: 0.5)
                        .animation(.easeInOut.delay(0.03), value: status)
                } else {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(status ? Constants.inputBorderColorEnabled :
                                    Constants.inputBorderColorDisabled, lineWidth: 0.5)
                        .animation(.easeInOut.delay(0.03), value: status)
                }
                if status {
                    Rectangle()
                        .frame(width: 1, height: 36)
                        .foregroundColor(.black)
                        .opacity(cursorIsVisible ? 1 : 0)
                        .animation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true), value: cursorIsVisible)
                        .onAppear {
                            cursorIsVisible.toggle()
                        }
                }
            }
        }
    }
    
    struct Constants {
        static let inputBorderColorDisabled: Color = Color(red: 0.87, green: 0.87, blue: 0.88)
        static let inputBorderColorEnabled: Color = Color(red: 0.19, green: 0.19, blue: 0.19)
    }
}

extension Binding where Value == String {
    func limit(_ length: Int) -> Self {
        if wrappedValue.count > length {
            DispatchQueue.main.async {
                self.wrappedValue = String(self.wrappedValue.prefix(length))
            }
        }
        return self
    }
}

#Preview {
    ContentView(viewModel: OTPViewModel(maxCharacters: 4, isError: false))
}
