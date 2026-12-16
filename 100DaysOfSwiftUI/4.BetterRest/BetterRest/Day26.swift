//
//  Day26.swift
//  BetterRest
//
//  Created by Joseph on 16/12/26.
//

import SwiftUI

struct Day26: View {
	
	@State private var sleepAmount = 8.0
	@State private var wakeUp = Date.now
	
    var body: some View {
		Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
			.padding()
		VStack{
			DatePicker("Pick any date", selection: $wakeUp)
			//.labelsHidden() -> to hide "Pick a date"
			
			DatePicker("Pick 1-bounded date", selection: $wakeUp, in: Date.now...)
			
			DatePicker("Pick 2-bounded date", selection: $wakeUp, in: Date.now...Date.now.addingTimeInterval(86400))
			
			DatePicker("Pick any time", selection: $wakeUp, displayedComponents: .hourAndMinute)
				.onAppear {
					workingWithDates()
				}
			//date as string - 1
			Text(Date.now, format: .dateTime.hour().minute())
			Text(Date.now, format: .dateTime.day().month().year())
			Text(Date.now, format: .dateTime.year().day().month())
			//date as string - 2
			Text(Date.now.formatted(date: .complete, time: .complete))
			
		}.padding()
    }
	
	func exampleDates() {
		//create Date instance one day from now in seconds
		let tomorrow = Date.now.addingTimeInterval(86400)
		//create range between the two
		let range = Date.now...tomorrow
	}
	
	//Working with dates
	func workingWithDates() {
		var components = DateComponents()
		components.hour = 8
		components.minute = 0
		let date = Calendar.current.date(from: components) ?? .now
	}
	
	func makeDateComponent() {
		let someDate = Date.now
		let components = Calendar.current.dateComponents([.hour, .minute], from: someDate)
		let hour = components.hour ?? 0
		let minute = components.minute ?? 0
	}
	
	
}


#Preview {
    Day26()
}
