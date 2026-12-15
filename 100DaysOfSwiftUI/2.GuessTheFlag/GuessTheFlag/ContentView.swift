//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Joseph on 13/12/26.
//

import SwiftUI

struct ContentView: View {
	@State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Monaco", "Poland", "Spain", "UK", "US", "Russia"].shuffled()
	@State private var correctAnswer = Int.random(in: 0...2)
	@State private var showingScore = false
	@State private var scoreTitle = ""
	@State var score = 0
	
	@State private var soFar = 0
	@State private var gameEnd = false
	
    var body: some View {
		VStack(spacing: 30) {
			VStack {
				Text("Tap the flag of")
					.font(.subheadline.weight(.heavy))
				Text(countries[correctAnswer])
					.font(.largeTitle.weight(.semibold))
			}
			ForEach(0..<3) { number in
				Button {
					flagTapped(number)
				} label: {
					FlagImage(flagName: countries[number])
				}
			}
			Text("Score: \(score)")
				.font(.title.bold())
			Text("So far: \(soFar)")
				.opacity(soFar == 0 ? 0 : 1)
		}
		.alert(scoreTitle, isPresented: $showingScore) {
			Button("Continue", action: askQuestion)
		} message: {
			Text("Your score is \(score)")
		}
		
		.alert(scoreTitle, isPresented: $gameEnd) {
			Button("Reset", action: reset )
		} message: {
			Text("Your total score is \(score) / \(soFar)")
		}
	}
	
	func flagTapped(_ number: Int) {
		soFar += 1
		if number == correctAnswer {
			scoreTitle = "Correct"
			score += 1
		} else {
			scoreTitle = "Wrong. That's the flag of \(countries[number])"
		}
		if soFar == 8 {
			gameEnd = true
		} else {
			showingScore = true
		}
	}
	
	func askQuestion() {
		if soFar == 8 {
			return
		} else {
			countries.shuffle()
			correctAnswer = Int.random(in: 0...2)
		}
	}
	
	func reset() {
		countries.shuffle()
		correctAnswer = Int.random(in: 0...2)
		score = 0
		soFar = 0
	}
}

struct FlagImage: View {
	var flagName: String
	var body: some View {
		Image(flagName)
			.clipShape(.capsule)
			.shadow(radius: 5)
	}
}

#Preview {
    ContentView()
}
