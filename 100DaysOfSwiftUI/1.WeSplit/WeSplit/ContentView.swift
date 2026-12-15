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
	var totalAmount: Double {
		return checkAmount + tipValue
	}
	var totalPerPerson: Double {
		let peopleCount = Double(numberOfPeople + 2) //important
		return totalAmount/peopleCount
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
						ForEach(0..<101) {
							Text($0, format: .percent)
						}
					}.pickerStyle(.navigationLink)
					Text(tipValue, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
				}
				Section("Total Amount") {
					Text(totalAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
						.foregroundStyle(tipPercentage == 0 ? .red : .primary)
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
