//
//  ContentView.swift
//  WordScramble
//
//  Created by Joseph on 16/12/26.
//

import SwiftUI

struct ContentView: View {
	@State private var usedWords = [String]()
	@State private var rootWord = ""
	@State private var newWord = ""
	
	@State private var errorTitle = ""
	@State private var errorMessage = ""
	@State private var showingError = false
	
	var score: Int {
		var letterScore = usedWords.reduce(0) { total, word in
			total + (word.count*2)
		}
		return letterScore + usedWords.count
	}
	
    var body: some View {
		NavigationStack {
			ZStack(alignment: .bottom) {
				List {
					Section {
						TextField("Enter your word", text: $newWord)
							.textInputAutocapitalization(.never)
					}
					Section {
						ForEach(usedWords, id: \.self) { word in
							HStack {
								Image(systemName: "\(word.count).circle")
								Text(word)
							}
						}
					}
				}
				Text("\(score)")
					.font(.largeTitle)
					.bold()
					.padding(.horizontal, 20)
					.padding(.vertical, 8)
					.glassEffect()
					.shadow(radius: 2)
			}
			
			.navigationTitle(rootWord)
			.toolbar {
				Button("Restart", action: restartGame)
			}
			.onSubmit(addNewWord)
			.onAppear(perform: startGame)
			.alert(errorTitle, isPresented: $showingError) {
				Button("OK") { }
			} message : {
					Text(errorMessage)
			}
		}
    }
	
	func addNewWord() {
		let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
		
		guard answer.count > 2 else {
			wordError(title: "Too short", message: "Just one letter more")
			return
		}
		guard isOriginal(word: answer) else {
			wordError(title: "Word already used", message: "Be original")
			return
		}
		guard isPossible(word: answer) else {
			wordError(title: "Word not possible", message: "Can't spell that from \(rootWord)")
			return
		}
		guard isReal(word: answer) else {
			wordError(title: "Word not recognized", message: "Making shit up?")
			return
		}
		guard answer != rootWord else {
			wordError(title: "Same word", message: "Atleast make an effort")
			return
		}
		withAnimation {
			usedWords.insert(answer, at: 0)
		}
		newWord = ""
	}
	
	//finding and loading our word list
	func startGame() {
		//find URL in bundle
		if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt") {
			//load contents
			if let startWords = try? String(contentsOf: startWordsURL, encoding: .utf8) {
				//make loaded string into array of strings
				let allWords = startWords.components(separatedBy: "\n")
				//pick random word from array
				rootWord = allWords.randomElement() ?? "silkworm"
				return
			}
		}
		fatalError("could not load start.txt")
	}
	
	func isOriginal(word: String) -> Bool {
		!usedWords.contains(word)
	}
	
	func isPossible(word: String) -> Bool {
		var tempWord = rootWord
		
		for letter in word {
			if let pos = tempWord.firstIndex(of: letter) {
				tempWord.remove(at: pos)
			} else {
				return false
			}
		}
		return true
	}
	
	func isReal(word: String) -> Bool {
		let checker = UITextChecker()
		let range = NSRange(location: 0, length: word.utf16.count)
		let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
		//
		return misspelledRange.location == NSNotFound
	}
	
	func wordError(title: String, message: String) {
		errorTitle = title
		errorMessage = message
		showingError = true
	}
	
	func restartGame() {
		startGame()
		usedWords.removeAll()
	}
	
	
}

#Preview {
    ContentView()
}
