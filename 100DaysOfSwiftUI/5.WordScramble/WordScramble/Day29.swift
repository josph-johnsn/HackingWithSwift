//
//  Day29.swift
//  WordScramble
//
//  Created by Joseph on 16/12/26.
//

import SwiftUI

struct Day29: View {
    var body: some View {
		List {
			Section("Section 1") {
				Text("Static row 1")
				Text("Static row 2")
			}
			
			Section("Section 2") {
				ForEach(0..<5) {
					Text("Dynamic row \($0)")
				}
			}
			
			Section("Section 3") {
				Text("Static row 3")
				Text("Static row 4")
			}
		}.listStyle(.grouped)
    }
	
	func urlThing() {
		//to get a file from bundle
		if let fileURL = Bundle.main.url(forResource: "someFile", withExtension: "txt") {
			// load data in the file as string
			if let fileContents = try? String(contentsOf: fileURL) {
				//string is in fileContents
			}
		}
	}
	
	func workWithStrings() {
		let input = "a b c"
		let letters = input.components(separatedBy: " ")	//array
		
		let letter = letters.randomElement()	//letter: String?
		//remove characters from start and end of string
		let trimmed = letter?.trimmingCharacters(in: .whitespacesAndNewlines)
	}
	
	//1. create UITextChecker instance
	//2. how much of our string to check
	//3. pass range & position to check spelling from
	//4. get back range of misspelling
	func spellCheck() {
		let word = "swift"
		let checker = UITextChecker()	//1
		
		let range = NSRange(location: 0, length: word.utf16.count)	//2
		
		let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")	//3+4
		
		//NSNotFound because no 'nil' in obj c
		let allGood = misspelledRange.location == NSNotFound
	}
}

#Preview {
    Day29()
}
