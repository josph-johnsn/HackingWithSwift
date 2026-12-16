//
//  ContentView.swift
//  BetterRest
//
//  Created by Joseph on 16/12/26.
//

import CoreML
import SwiftUI

struct ContentView: View {
	
	@State private var wakeUp = defaultWakeTime
	@State private var sleepAmount = 8.0
	@State private var coffeeAmount = 1
	
	static var defaultWakeTime: Date {
		var components = DateComponents()
		components.hour = 7
		components.minute = 0
		return Calendar.current.date(from: components) ?? .now
	}
	
    var body: some View {
		NavigationStack {
			Form {
				Section("Wake up time") {
					DatePicker("Enter time", selection: $wakeUp, displayedComponents: .hourAndMinute)
						.labelsHidden()
						.frame(maxWidth: .infinity, alignment: .trailing)
				}
					
				Section("Desired Sleep") {
					Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
				}
		
				Section("Coffee Intake") {
					Stepper("^[\(coffeeAmount) cup](inflect: true)", value: $coffeeAmount, in: 1...10)
					
					Picker("Coffee Cups", selection: $coffeeAmount) {
						ForEach(1...10, id:\.self) { number in
							Text("^[\(number) cup](inflect: true)")
						}
					}
				}
				
				Section("Sleep at") {
					Text(calculateBedtime())
						.font(.largeTitle)
						.frame(maxWidth: .infinity, alignment: .center)
				}
			}
			.navigationTitle("BetterRest")
		}
    }
	
	//FIXME: model is loaded on each view refresh
	// add model as stored property
	func calculateBedtime() -> String {
		do {
			let config = MLModelConfiguration()
			let model = try SleepCalculator(configuration: config)
			let components = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
			let hour = (components.hour ?? 0) * 60 * 60
			let minute = (components.minute ?? 0) * 60
			let prediction = try model.prediction(wake: Double(hour+minute), estimatedSleep: sleepAmount, coffee: Double(coffeeAmount))
			let sleepTime = wakeUp - prediction.actualSleep
			return sleepTime.formatted(date: .omitted, time: .shortened)
		} catch {
			return "Error"
		}
	}
}

#Preview {
    ContentView()
}
