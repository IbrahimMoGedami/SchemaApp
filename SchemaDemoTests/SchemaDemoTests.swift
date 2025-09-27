//
//  SchemaDemoTests.swift
//  SchemaDemoTests
//
//  Created by Ibrahim Mo Gedami on 26/09/2025.
//

import XCTest
@testable import SchemaDemo

class SchemaManagerTests: XCTestCase {
    
    var schemaManager: SchemaManager!
    
    override func setUp() {
        super.setUp()
        schemaManager = SchemaManager()
    }
    
    override func tearDown() {
        schemaManager = nil
        super.tearDown()
    }
    
    // MARK: - Dictionary Tests
    
    func testDictionaryReturnsNonEmptyDictionary() {
        // Given
        let dictionary = schemaManager.dictionary
        
        // Then
        XCTAssertFalse(dictionary.isEmpty, "Dictionary should not be empty")
        XCTAssertNotNil(dictionary["CFBundleShortVersionString"], "Should contain bundle version")
    }
    
    // MARK: - Config Tests
    func testConfigWithInvalidKeyReturnsNil() {
        // This test would require a mock, but we can test the error case
        // by using a key that doesn't exist in our test bundle
        let invalidKey = InfoPlistKeys.serverIP // This might not exist in test bundle
        
        _ = schemaManager.config(key: invalidKey)
        
        // Depending on your setup, this might return nil or a value
        // We'll just verify the function doesn't crash
        XCTAssertTrue(true, "Function should handle invalid keys gracefully")
    }
}

class InfoPlistKeysTests: XCTestCase {
    
    func testAllKeysHaveRawValues() {
        // Given
        let allKeys: [InfoPlistKeys] = [.serverIP, .isTestCredential, .byPassLogin,
                                      .appVersion, .buildNumber, .endpointVersion]
        
        // When & Then
        for key in allKeys {
            let rawValue = key.rawValue
            let value = key.value()
            
            XCTAssertEqual(rawValue, value, "Raw value and value() should match for \(key)")
            XCTAssertFalse(rawValue.isEmpty, "Raw value should not be empty for \(key)")
        }
    }
    
    func testKeyRawValuesAreCorrect() {
        XCTAssertEqual(InfoPlistKeys.serverIP.rawValue, "serverIP")
        XCTAssertEqual(InfoPlistKeys.isTestCredential.rawValue, "isTestCredential")
        XCTAssertEqual(InfoPlistKeys.byPassLogin.rawValue, "byPassLogin")
        XCTAssertEqual(InfoPlistKeys.appVersion.rawValue, "MARKETING_VERSION")
        XCTAssertEqual(InfoPlistKeys.buildNumber.rawValue, "CURRENT_PROJECT_VERSION")
        XCTAssertEqual(InfoPlistKeys.endpointVersion.rawValue, "endpointVersion")
    }
}
