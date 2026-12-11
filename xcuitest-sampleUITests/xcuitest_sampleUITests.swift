//
//  xcuitest_sampleUITests.swift
//  xcuitest-sampleUITests
//
//  Created by Jochen Delabie on 12/11/2021.
//

import XCTest

class xcuitest_sampleUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()
        
        enterText(in: app.textFields["inputA"], "10")
        enterText(in: app.textFields["inputB"], "20")

        app.buttons["calculate"].tap()

        let sum = app.textFields["sum"]
        XCTAssertEqual(sum.value as? String, "30")
    }

    // Tap the (empty) field, type the value and check it landed before
    // moving on, so a typing problem fails at the field instead of as a
    // wrong sum.
    private func enterText(in field: XCUIElement, _ text: String,
                           file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(field.waitForExistence(timeout: 10), "\(field) not found", file: file, line: line)
        field.tap()
        field.typeText(text)
        XCTAssertEqual(field.value as? String, text, file: file, line: line)
    }

}
