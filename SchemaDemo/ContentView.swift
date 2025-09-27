//
//  ContentView.swift
//  SchemaDemo
//
//  Created by Ibrahim Gedami on 24/07/2025.
//

import SwiftUI

struct ContentView: View {
    
    let manager = Constants()
    
    var body: some View {
        VStack(spacing: 20) {
            Text(manager.apiVersion)
            Text(manager.baseIPAddressServer)
//            Text("\(manager.isPassByBranchLoginCredential)")
//            Text("\(manager.isPassByLoginProcess)")
        }
        .padding()
        .onAppear {
            let apiVersion = manager.apiVersion
            debugPrint(apiVersion)
            let baseIPAddressServer = manager.baseIPAddressServer
            debugPrint(baseIPAddressServer)
        }
    }
}

#Preview {
    ContentView()
}
