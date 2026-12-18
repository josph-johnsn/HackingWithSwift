//
//  ContentView.swift
//  Edutainment
//
//  Created by Joseph on 17/12/26.
//

import SwiftUI

struct Question: Hashable {
	var question: String
	var answer: Int
}

/*
 Attempt 1:
 bugs:
	1. .onSubmit won't fire .keyboardType(.decimalPad) has no Return key
	2. after "Question Over", users can keep submitting previous answer infinitely
	3. correctAnswer not cleared in pt 2
	4. "Load" doesn't reset score or showQuestion
	5. textfield always shows previous answer bcoz of answerReceived
struct ContentView: View {
	@State private var timesTable = Int.random(in: 2...12)
	@State private var selectedNumber = 5	//noOfQuestions to be asked
	let noOfQuestions = [5,10,20]
	
	@State private var arrayOfQuestions: [Question] = []
	@State private var showQuestion = false
	
	
	@State private var answerReceived = 0
	@State private var score = 0
	
    var body: some View {
        VStack {
			Text("Score: \(score)")
				.padding()
			Text("Table of: \(timesTable)")
			Stepper("Choose Table", value: $timesTable, in: 2...12)
				.padding()
				.labelsHidden()
			Picker("Number of Questions", selection: $selectedNumber) {
				ForEach(noOfQuestions, id: \.self) { num in
					Text("\(num)")
				}
			}.pickerStyle(.segmented)
				.padding()
			
			HStack {
				Button("Load") {
					arrayOfQuestions = fillQuestionsArray()	//fills the array
				}
				.padding()
				.glassEffect()
				
				Button("Show Question") {
					showQuestion = true
					questionText = askQuestion()
				}
				.padding()
				.glassEffect()
			}
			if showQuestion {
				Text(questionText)
				TextField("Your answer", value: $answerReceived, format: .number)
					.keyboardType(.decimalPad) //FIXME: has no Return key
					.padding()
					.onSubmit {
						checkAnswer(answerReceived)
						showAlert = true
					}
			}
		}
		.padding()
		.alert(isCorrect ? "Correct" : "Wrong", isPresented: $showAlert) {
			Button("OK") { showQuestion = false }
		} message: {
			Text(isCorrect ? "Amazing" : "Answer: \(correctAnswer)")
		}
    }
	
	func fillQuestionsArray() -> [Question] {
		var arrayOfQuestions: [Question] = []
		
		for index in 1...selectedNumber {
			let row = Question(question: "\(index) x \(timesTable)", answer: index * timesTable)
			arrayOfQuestions.append(row)
			//print("\(row.question) = \(row.answer)")
		}
		print("\(arrayOfQuestions.count) loaded")
		arrayOfQuestions.shuffle()	//had put it in askQuestion() before
		return arrayOfQuestions
	}
	
	@State private var questionText = ""
	@State private var correctAnswer = 0
	/*
	func askQuestion() -> String {
		if !arrayOfQuestions.isEmpty {
			if let index = arrayOfQuestions.indices.randomElement() {
				let removed = arrayOfQuestions.remove(at: index)
				print(removed.question)
				correctAnswer = removed.answer
				return removed.question
			}
			return "Error"
		}
		return "Questions over"
	}
	 */
	
	//	popLast() is faster O(1) per pop vs. O(n) array shifting on each remove(at:)
	//  using arrayOfQuestions.shuffle() and then arrayOfQuestions.popLast()
	func askQuestion() -> String {
		guard !arrayOfQuestions.isEmpty else { return "Question Over"}
		guard let poppedQuestion = arrayOfQuestions.popLast() else { return "Error" }
		print(poppedQuestion.question)
		correctAnswer = poppedQuestion.answer
		return poppedQuestion.question
	}
	
	@State private var showAlert = false
	@State private var isCorrect = false
	func checkAnswer(_ answer: Int) {
		if answer == correctAnswer {
			isCorrect = true
			score += 1
			print("Correct")
		} else {
			isCorrect = false
			print(answer)
			print("Wrong. Answer: \(correctAnswer)")
		}
	}
	
}
*/

struct ContentView: View {
	@State private var timesTable = Int.random(in: 2...12)
	@State private var selectedNumber = 5
	let noOfQuestions = [5,10,20]
	
	@State private var arrayOfQuestions: [Question] = []
	@State private var showQuestion = false
	@State private var gameOver = false
	
	@State private var answerReceived: Int?
	@State private var score = 0
	
	@FocusState private var isAnswerFocused: Bool	//AI fix for keyboard bug

	var body: some View {
		VStack {
			Text("Score: \(score)")
				.padding()
			Text("Table of: \(timesTable)")
			Stepper("Choose Table", value: $timesTable, in: 2...12)
				.padding()
				.labelsHidden()
			Picker("Number of Questions", selection: $selectedNumber) {
				ForEach(noOfQuestions, id: \.self) { num in
					Text("\(num)")
				}
			}.pickerStyle(.segmented)
				.padding()
			
			HStack {
				Button("Load") {
					arrayOfQuestions = fillQuestionsArray()	//fills the array
				}
				.padding()
				.glassEffect()
				
				Button("Show Question", action: askQuestion)
				.padding()
				.glassEffect()
				.disabled(showQuestion || gameOver || arrayOfQuestions.isEmpty)
			}
			if gameOver {
				Text("Game Over")
			} else if showQuestion {
				Text(questionText)
				TextField("Your answer", value: $answerReceived, format: .number)
					.keyboardType(.numberPad)
					.padding()
					.focused($isAnswerFocused)
					//.onSubmit {
					//	checkAnswer(answerReceived)
						//showAlert = true <- wrong because empty submission
					//}
			}
		}
		.padding()
		.toolbar {		//AI suggestion
			ToolbarItemGroup(placement: .keyboard) {
				Spacer()
				Button("Submit") {
					checkAnswer(answerReceived)
				}
				.padding()
			}
		}
		.alert(isCorrect ? "Correct" : "Wrong", isPresented: $showAlert) {
			Button("OK") {
				//showQuestion = false	<- delay on textfield when alert dismissed
				if arrayOfQuestions.isEmpty {
					gameOver = true	//bcoz of disabled "Show Question" button
				}
			}
		} message: {
			Text(isCorrect ? "Amazing" : "Answer: \(correctAnswer ?? 0)")
		}
		
	}
	
	func fillQuestionsArray() -> [Question] {
		var arrayOfQuestions: [Question] = []
		
		for index in 1...selectedNumber {
			let row = Question(question: "\(index) x \(timesTable)", answer: index * timesTable)
			arrayOfQuestions.append(row)
			//print("\(row.question) = \(row.answer)")
		}
		print("\(arrayOfQuestions.count) loaded")
		arrayOfQuestions.shuffle()	//had put it in askQuestion() before
		gameOver = false
		showQuestion = false
		answerReceived = nil//protects typing without submitting and pressing Load
		score = 0
		return arrayOfQuestions
	}
	
	@State private var questionText = ""
	@State private var correctAnswer: Int?
	/*
	 func askQuestion() -> String {
	 if !arrayOfQuestions.isEmpty {
	 if let index = arrayOfQuestions.indices.randomElement() {
	 let removed = arrayOfQuestions.remove(at: index)
	 print(removed.question)
	 correctAnswer = removed.answer
	 return removed.question
	 }
	 return "Error"
	 }
	 return "Questions over"
	 }
	 */
	
	//	popLast() is faster O(1) per pop vs. O(n) array shifting on each remove(at:)
	//  using arrayOfQuestions.shuffle() and then arrayOfQuestions.popLast()
	func askQuestion() {
		guard let poppedQuestion = arrayOfQuestions.popLast() else {
			questionText = ""
			correctAnswer = nil
			showQuestion = false
			//gameOver = true	-> moved to OK button in alert
			return
		}
		print(poppedQuestion.question)
		showQuestion = true
		questionText = poppedQuestion.question
		correctAnswer = poppedQuestion.answer
	}
	
	
	@State private var showAlert = false
	@State private var isCorrect = false
	func checkAnswer(_ answer: Int?) {
		guard let answer else { return }	//ignores empty submissions
		isAnswerFocused = false
		showQuestion = false
		if answer == correctAnswer {
			isCorrect = true
			score += 1
		} else {
			isCorrect = false
			print(answer)
		}
		answerReceived = nil
		showAlert = true		//doesn't trigger on empty submission
	}
	
}

#Preview {
    ContentView()
}
