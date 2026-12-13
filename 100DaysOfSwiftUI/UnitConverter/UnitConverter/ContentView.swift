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
	let inputUnits: [TempUnit] = [.celsius, .fahrenheit, .kelvin]
	let outputUnits: [TempUnit] = [.celsius, .fahrenheit, .kelvin]
	
	@FocusState private var isFocused: Bool
	
	var output: Double {		//TODO: standin
		input * 4
	}
	
	var middleValue: Double {	//celsius is middle value
		switch inputUnit {
		case .celsius:
			return input
		case .fahrenheit:
			return input * 1.8 + 32
		case .kelvin:
			return input + 273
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
					Text(output, format: .number)
					Picker("Input Unit", selection: $inputUnit) {
						ForEach(units, id:\.self) {
							Text($0.rawValue)
						}
					}.pickerStyle(.segmented)
				}
			}
			.navigationTitle("Converter")
			.toolbar {
				if isFocused {
					Button("Done") { isFocused = false }
				}
			}
		}
	
	}
}

#Preview {
    ContentView()
}
