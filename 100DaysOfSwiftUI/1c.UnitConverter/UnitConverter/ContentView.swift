//
//  ContentView.swift
//  UnitConverter
//
//  Created by Joseph on 13/12/26.
//

import SwiftUI

struct ContentView: View {
	enum TempUnit: String {
		case celsius, fahrenheit, kelvin
	}
	
	@State private var input = 0.0
	@State private var inputUnit = TempUnit.celsius
	@State private var outputUnit = TempUnit.celsius
	let units: [TempUnit] = [.celsius, .fahrenheit, .kelvin]
	@FocusState private var isFocused: Bool
	
	var output: Double {
		switch outputUnit {
		case .celsius:
			return middleValue
		case .fahrenheit:
			return (middleValue * 1.8) + 32
		case .kelvin:
			return middleValue + 273.15
		}
	}
	
	var middleValue: Double {	//celsius is middle value
		switch inputUnit {
		case .celsius:
			return input
		case .fahrenheit:
			return (input - 32) / 1.8
		case .kelvin:
			return input - 273.15
		}
	}
	
	
	var body: some View {
		NavigationStack {
			Form {
				Section("Input") {
					TextField("Input", value: $input, format:.number)
						.keyboardType(.decimalPad)
						.focused($isFocused)
					Picker("Input Unit", selection: $inputUnit) {
						ForEach(units, id:\.self) {
							Text($0.rawValue)
						}
					}.pickerStyle(.segmented)
				}
				
				Section("Output") {
					Text(output, format: .number.precision(.fractionLength(2)))
					Picker("Output Unit", selection: $outputUnit) {
						ForEach(units, id:\.self) {
							Text($0.rawValue)
						}
					}.pickerStyle(.segmented)
				}
			}
			.navigationTitle("Converter")
			.toolbar {
				Button("Done") { isFocused = false }
					.disabled(!isFocused)
			}
		}
	
	}
}

#Preview {
    ContentView()
}
