//
//  Constants.swift
//  SchemaDemo
//
//  Created by Ibrahim Gedami on 24/07/2025.
//

import Foundation

class Constants {
    
    // MARK: - Schema Config
    
    @objc lazy var baseIPAddressServer: String = {
        var serverValue = ""
        if let value = SchemaManager().config(key: InfoPlistKeys.serverIP) {
            serverValue = value
        }
        return serverValue
    }()
    
    lazy var apiVersion: String = {
        let defaultValue = ""
        guard let value = SchemaManager().config(key: .endpointVersion) else {
            return defaultValue
        }
        return value
    }()
    

    lazy var isPassByBranchLoginCredential: Bool = {
        guard let value = SchemaManager().config(key: InfoPlistKeys.isTestCredential), let boolValue = Bool(value) else { return false }
        return boolValue
    }() /// to enable testCredential

    lazy var isPassByLoginProcess: Bool = {
        guard let value = SchemaManager().config(key: InfoPlistKeys.byPassLogin), let boolValue = Bool(value) else { return false }
        return boolValue
    }()
       
}
