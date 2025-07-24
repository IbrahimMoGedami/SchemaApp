//
//  SchemaManager.swift
//  SchemaDemo
//
//  Created by Ibrahim Gedami on 24/07/2025.
//

import Foundation

struct SchemaManager {
    
    var dictionary: [String: Any] {
        get {
            guard let dic = Bundle.main.infoDictionary else {
                print("Something went wrong, plist is not found.")
                return [:]
            }
            return dic
        }
    }
    
    func config(key: InfoPlistKeys) -> String? {
        guard let value = key.value() else {
            print("Something went wrong, Key: \"\(key)\" not found.")
            return nil
        }
        guard let value = dictionary[value] as? String else {
            print("Something went wrong, Value for key: \"\(key)\" not found in infoPlist dictionary.")
            return nil
        }
        return value
    }
    
}

enum InfoPlistKeys: String {
    
    case serverIP
    case isTestCredential
    case byPassLogin
    case appVersion = "MARKETING_VERSION"
    case buildNumber = "CURRENT_PROJECT_VERSION"
    case endpointVersion
    
    func value() -> String? {
        return self.rawValue
    }
    
}

enum AppSchema: String {
    
    case production
    case staging
    
    var value: String {
        self.rawValue
    }
    
    static var environment: AppSchema? {
#if PRODUCTION
        return .production
#elseif STAGING
        return .staging
#else
        return .staging
#endif
    }
    
}
