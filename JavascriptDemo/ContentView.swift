//
//  ContentView.swift
//  JavascriptDemo
//
//  Created by Angelos Staboulis on 21/3/26.
//

import SwiftUI
import JavaScriptCore

struct ContentView: View {
    @State private var phrase:String = ""
    @State private var stringHelper:JSStringHelper?
    @State private var capitalized:String?
    @State private var length:String?
    @State private var reverse:String?
    var body: some View {
        VStack {
            Text("Enter your phrase").frame(width:300,alignment: .leading)
            TextField("Enter your phrase", text: $phrase).frame(width:300,alignment: .leading)
            Button(action: {
                let context = JSContext()!

                if let jsPath = Bundle.main.path(forResource: "StringHelper", ofType: "js") {
                    let jsCode = try! String(contentsOfFile: jsPath)
                    context.evaluateScript(jsCode)
                }

                stringHelper = JSStringHelper(phrase, in: context)
                if let helper = stringHelper {
                    capitalized = helper.capitalize()
                    length = String(describing:helper.length())
                    reverse = helper.reverse()
                }
                
                
                
            }, label: {
                Text("Run Javascript")
            })
            if let capitalize = capitalized,
               let len = length,
               let reversed = reverse {
                Text("Capitalize = " + capitalize)
                Text("Length = " + len)
                Text("Reverse = " + reversed)
            }
        }.onAppear {
             

        }
       
    }
}


