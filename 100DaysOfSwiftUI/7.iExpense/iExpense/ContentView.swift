//
//  ContentView.swift
//  iExpense
//
//  Created by Joseph on 18/12/26.
//
import Observation
import SwiftUI

struct ExpenseItem: Identifiable, Codable {
	var id = UUID()
	let name: String
	let type: String
	let amount: Double
}

@Observable
class Expenses {
	var items = [ExpenseItem]() {
		didSet {
			if let encoded = try? JSONEncoder().encode(items) {
				UserDefaults.standard.set(encoded, forKey: "Items")
			}
			print(items.count)
			for item in items {
				print("\(item.name):\(item.amount)", terminator: " ")
			}
		}
	}
	//cannot use @AppStorage because it is tied to Views,
	//works for primitive types, here its a refernce type
	//cannot be shared between Views like @Observable
	
	var personalItems: [ExpenseItem] {
		items.filter { $0.type == "Personal" }
	}
	
	var businessItems: [ExpenseItem] {
		items.filter { $0.type == "Business" }
	}
	
	init() {
		if let savedItems = UserDefaults.standard.data(forKey: "Items") {
			if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
				items = decodedItems
				return
			}
		}
		items = []	//empty array if unable to get from UserDefaults
	}
}

struct ContentView: View {
	@State private var showingAddExpense = false
	@State private var expenses = Expenses()
	
	var body: some View {
		NavigationStack {
			List {
				Section("Personal") {
					ForEach(expenses.personalItems) { item in
						HStack {
							VStack(alignment: .leading) {
								Text(item.name)
									.font(.headline)
								Text(item.type)
							}
							
							Spacer()
							Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
								.modifier(NumberStyle(moneyAmount: item.amount))
						}
					}
					.onDelete { offsets in
						removeFilteredItems(at: offsets, from: expenses.personalItems)
					}
				}
				
				Section("Business") {
					ForEach(expenses.businessItems) { item in
						HStack {
							VStack(alignment: .leading) {
								Text(item.name)
									.font(.headline)
								Text(item.type)
							}
							
							Spacer()
							Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
								.modifier(NumberStyle(moneyAmount: item.amount))
						}
					}
					.onDelete { offsets in
						removeFilteredItems(at: offsets, from: expenses.businessItems)
					}
				}
			}
			.navigationTitle("iExpense")
			.toolbar {
				Button("Add Expense", systemImage: "plus") {
					showingAddExpense = true
				}
				EditButton()
			}
			.sheet(isPresented: $showingAddExpense) {
				AddView(expenses: expenses)
			}
		}
    }
	
	func removeFilteredItems(at offsets: IndexSet, from filteredItems: [ExpenseItem]) {
		for offset in offsets {
			let id = filteredItems[offset].id
			expenses.items.removeAll { $0.id == id }
		}
	}
}

struct NumberStyle: ViewModifier {
	let moneyAmount: Double
	func body(content: Content) -> some View {
		
		switch moneyAmount {
		case ..<10:
			content
				.foregroundStyle(.green)
		case 10...100:
			content
				.foregroundStyle(.orange)
		default:
			content
				.foregroundStyle(.red)
		}
	}
}


#Preview {
    ContentView()
}
