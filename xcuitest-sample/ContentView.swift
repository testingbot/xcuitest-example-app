//
//  ContentView.swift
//  xcuitest-sample
//
//  Created by Jochen Delabie on 12/11/2021.
//

import SwiftUI
import Combine

struct ContentView: View {
    // Inputs start empty (with a "0" placeholder) so typing a number never
    // has to replace an existing value first.
    @State private var inputA = ""
    @State private var inputB = ""
    @State private var sum = 0
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("InputA")
                            .border(Color.gray, width: 2)
                            .padding()
                            .multilineTextAlignment(.trailing)
                TextField("0", text: $inputA)
                            .border(Color.gray, width: 2)
                            .padding()
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .accessibilityIdentifier("inputA")
            }
            
            HStack() {
                Text("InputB")
                            .border(Color.gray, width: 2)
                            .padding()
                            .multilineTextAlignment(.trailing)
                TextField("0", text: $inputB)
                            .border(Color.gray, width: 2)
                            .padding()
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .accessibilityIdentifier("inputB")
            }
            
            Spacer()
            HStack() {
                Spacer()
                Button("Calculate") {
                    sum = (Int(inputA) ?? 0) + (Int(inputB) ?? 0)
                }
                .accessibilityIdentifier("calculate")
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                Spacer()
            }
            
            HStack() {
                Text("Sum")
                            .border(Color.gray, width: 2)
                            .padding()
                            .multilineTextAlignment(.trailing)
                TextField("", value: $sum, formatter: NumberFormatter())
                            .border(Color.gray, width: 2)
                            .padding()
                            .disabled(true)
                            .multilineTextAlignment(.trailing)
                            .accessibilityIdentifier("sum")
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
