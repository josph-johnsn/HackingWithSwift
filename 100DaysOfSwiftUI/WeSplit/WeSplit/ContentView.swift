import SwiftUI

struct ContentView: View {
	@State private var checkAmount = 0.0
	@State private var numberOfPeople = 2
	@State private var tipPercentage = 20
	@FocusState private var amountIsFocused: Bool
	let tipPercentages = [10, 15, 20, 25, 0]
	
	
	var tipValue: Double {
		checkAmount/100 * Double(tipPercentage)
	}
	var totalPerPerson: Double {
		let peopleCount = Double(numberOfPeople + 2) //important
		let tipValue = checkAmount/100 * Double(tipPercentage)
		let total = checkAmount + tipValue
		return total/peopleCount
	}
	
	var body: some View {
		NavigationStack {
			Form {
				Section{
					TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
						.keyboardType(.decimalPad)
						.focused($amountIsFocused)
					Picker("Number of People", selection: $numberOfPeople) {
						ForEach(2..<100) { row in
							Text("\(row) people")
						}
					}.pickerStyle(.navigationLink)
				}
				Section("Tip Percentage"){
					Picker("Tip", selection: $tipPercentage) {
						ForEach(tipPercentages, id: \.self) {
							Text($0, format: .percent)
						}
					}.pickerStyle(.segmented)
					Text(tipValue, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
				}
				Section("Total Per Person") {
					Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
				}
				
			}
			.navigationTitle("WeSplit")
			.toolbar {
				if amountIsFocused {
					Button("Done") {
						amountIsFocused = false
					}
				}
			}
		}
	}
}

#Preview {
    ContentView()
}
