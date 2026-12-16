//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Joseph on 16/12/26.
//

import SwiftUI

/*
 //ATTEMPT 1
 //TODO: fix bug currentQuestion recomputed each time not like @State
struct ContentView: View {
	enum Turn: String {
		case rock = "🪨", paper = "📄", scissors = "✂️"
	}
	@State var count = 0
	@State var score = 0
	@State var shouldWin = Bool.random()
	@State var roundComplete = false
	@State var alertShown = false
	var turns: [Turn] = [.rock, .paper, .scissors]
	
	var currentQuestion: Turn {	//bug
		turns.randomElement()!
	}
	
	var body: some View {
		VStack(spacing: 40) {
			HStack {
				Text(currentQuestion.rawValue)
				Text(shouldWin ? "Wins" : "Loses")
			}
			.font(.title)
			VStack(spacing: 30) {
				ForEach(turns, id: \.self) { item in
					Button {
						tapped(item: item)
					} label: {
						Choice(text: item.rawValue)
					}
				}
			}
			Text("Score: \(score)")
			Text("Count: \(count)")
		}
		.padding()
		.alert("Your score: \(score)", isPresented: $alertShown) {
			Button("OK") {
				shouldWin.toggle()
			}
		}
		.alert("Total Score: \(score)/\(count)", isPresented: $roundComplete) {
			Button("Restart", action: reset)
		}
		
	}
	
	func tapped(item: Turn) {
		if count < 11 {
			count += 1
			if shouldWin {
				switch currentQuestion {
				case .rock:
					if item == .paper { score += 1 } else {score -= 1}
				case .paper:
					if item == .scissors { score += 1 } else {score -= 1}
				case .scissors:
					if item == .rock {score += 1 } else {score -= 1}
				}
			} else {
				switch currentQuestion {
				case .rock:
					if item == .scissors {score += 1} else {score -= 1}
				case .paper:
					if item == .rock {score += 1} else {score -= 1}
				case .scissors:
					if item == .paper {score += 1} else {score -= 1}
				}
			}
			alertShown.toggle()
		}
	}
	
	func reset() {
		count = 0
		score = 0
		shouldWin.toggle()
	}
	
}
 */

/*
//ATTEMPT 2
 //bugs:	1. duplicate tapped() in alert
			2. inverted logic 🤦‍♂️
			3. two alerts on same view
		
struct ContentView: View {
	enum Turn: String {
		case rock = "🪨", paper = "📄", scissors = "✂️"
	}
	@State var count = 0
	@State var score = 0
	@State var shouldWin = Bool.random()
	@State var roundComplete = false
	@State var alertShown = false
	var turns: [Turn] = [.rock, .paper, .scissors]
	
	@State var givenIndex = Int.random(in: 0..<3)
	
    var body: some View {
        VStack(spacing: 40) {
			HStack {
				Text(turns[givenIndex].rawValue)
				Text(shouldWin ? "wins against" : "loses to")
			}
			.font(.title)
			VStack(spacing: 30) {
				ForEach(turns, id: \.self) { item in
					Button {
						tapped(item: item)
					} label: {
						Choice(text: item.rawValue)
					}
				}
			}
			Text("Score: \(score)")
			Text("Count: \(count)")
        }
        .padding()
		.alert("Your score: \(score)", isPresented: $alertShown) {
			Button("OK") {
				tapped(item: turns[givenIndex])	//FIXME: duplicate call
			}
		}
		.alert("Total Score: \(score)/\(count)", isPresented: $roundComplete) {
			Button("Restart", action: reset)
		}										//FIXME: two alerts
		
    }
	
	//FIXME: inverted logic
	func tapped(item: Turn) {
		count += 1
		if shouldWin {
			switch turns[givenIndex] {
			case .rock:
				if item == .paper { score += 1 } else {score -= 1}
			case .paper:
				if item == .scissors { score += 1 } else {score -= 1}
			case .scissors:
				if item == .rock {score += 1 } else {score -= 1}
			}
		} else {
			switch turns[givenIndex] {
			case .rock:
				if item == .scissors {score += 1} else {score -= 1}
			case .paper:
				if item == .rock {score += 1} else {score -= 1}
			case .scissors:
				if item == .paper {score += 1} else {score -= 1}
			}
		}
		if count == 4 {
			roundComplete = true
			return
		}
		alertShown.toggle()
		shouldWin.toggle()
		givenIndex = Int.random(in: 0..<3)
	}
	
	func reset() {
		count = 0
		score = 0
		shouldWin.toggle()
	}
	
}
 
*/

/*
 
ATTEMPT 3
bugs:	1. double alert toggle
		2. next round ui update before alert shown
struct ContentView: View {
	enum Turn: String {
		case rock = "🪨", paper = "📄", scissors = "✂️"
	}
	@State var count = 0
	@State var score = 0
	@State var shouldWin = Bool.random()
	@State var showAlert = false
	var turns: [Turn] = [.rock, .paper, .scissors]
	
	var maxRounds = 4
	
	@State var givenIndex = Int.random(in: 0..<3)
	
	var alertTitle: String {
		if count == maxRounds {
			"Total score: \(score)/\(count)"
		} else {
			"Your score: \(score)"
		}
	}
	
	var body: some View {
		VStack(spacing: 40) {
			HStack {
				Text(turns[givenIndex].rawValue)
				Text(shouldWin ? "wins against" : "loses to")
			}
			.font(.title)
			VStack(spacing: 30) {
				ForEach(turns, id: \.self) { item in
					Button {
						tapped(item: item)
					} label: {
						Choice(text: item.rawValue)
					}
				}
			}
			Text("Score: \(score)")
			Text("Count: \(count)")
		}
		.padding()
		.alert(alertTitle, isPresented: $showAlert) {
			if count == maxRounds {
				Button("Restart", action: reset)
			} else {
				Button("OK") { }
			}
		}
	}

	func tapped(item: Turn) {
		count += 1
		if shouldWin {
			switch turns[givenIndex] {
			case .rock:
				if item == .scissors {score += 1} else {score -= 1}
			case .paper:
				if item == .rock {score += 1} else {score -= 1}
			case .scissors:
				if item == .paper {score += 1} else {score -= 1}
			}
		} else {
			switch turns[givenIndex] {
			case .rock:
				if item == .paper { score += 1 } else {score -= 1}
			case .paper:
				if item == .scissors { score += 1 } else {score -= 1}
			case .scissors:
				if item == .rock {score += 1 } else {score -= 1}
			}
		}
		//FIXME: next round setup should be after alert
		showAlert.toggle()
		shouldWin.toggle()
		givenIndex = Int.random(in: 0..<3)
	}
	
	func reset() {
		count = 0
		score = 0
		showAlert.toggle()		//FIXME: double toggle
		shouldWin.toggle()
		givenIndex = Int.random(in: 0..<3)
	}
}
*/
struct ContentView: View {
	enum Turn: String {
		case rock = "🪨", paper = "📄", scissors = "✂️"
	}
	@State private var count = 0
	@State private var score = 0
	@State private var shouldWin = Bool.random()
	@State private var showAlert = false
	let turns: [Turn] = [.rock, .paper, .scissors]
	
	let maxRounds = 4
	
	@State private var givenIndex = Int.random(in: 0..<3)
	
	var alertTitle: String {
		if count == maxRounds {
			"Total score: \(score)/\(count)"
		} else {
			"Your score: \(score)"
		}
	}
	
	var body: some View {
		VStack(spacing: 40) {
			HStack {
				Text(turns[givenIndex].rawValue)
				Text(shouldWin ? "wins against" : "loses to")
			}
			.font(.title)
			VStack(spacing: 30) {
				ForEach(turns, id: \.self) { item in
					Button {
						tapped(item: item)
					} label: {
						Choice(text: item.rawValue)
					}
				}
			}
			VStack {
				Text("Score: \(score)")
				Text("Count: \(count)")
			}
		}
		.padding()
		.alert(alertTitle, isPresented: $showAlert) {
			if count >= maxRounds {
				Button("Restart", action: reset)
			} else {
				Button("OK", action: nextRound)
			}
		}
	}
	
	func tapped(item: Turn) {
		count += 1
		if shouldWin {
			switch turns[givenIndex] {
			case .rock:
				if item == .scissors {score += 1} else {score -= 1}
			case .paper:
				if item == .rock {score += 1} else {score -= 1}
			case .scissors:
				if item == .paper {score += 1} else {score -= 1}
			}
		} else {
			switch turns[givenIndex] {
			case .rock:
				if item == .paper { score += 1 } else {score -= 1}
			case .paper:
				if item == .scissors { score += 1 } else {score -= 1}
			case .scissors:
				if item == .rock {score += 1 } else {score -= 1}
			}
		}
		showAlert.toggle()
	}
	
	func nextRound() {
		shouldWin.toggle()
		givenIndex = Int.random(in: 0..<3)
	}
	
	
	func reset() {
		count = 0
		score = 0
		shouldWin.toggle()
		givenIndex = Int.random(in: 0..<3)
	}
}

struct Choice: View {
	var text: String
	
	var body: some View {
		Text(text)
			.font(.system(size: 100))
			.shadow(radius: 5)
		
	}
}

#Preview {
    ContentView()
}
