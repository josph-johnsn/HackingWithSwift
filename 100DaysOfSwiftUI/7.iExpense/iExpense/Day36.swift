//
//  Day36.swift
//  iExpense
//
//  Created by Joseph on 18/12/26.
//

//import Observation
import SwiftUI

/*
//@State on a class doesnt see the property change thus doesnt
//SwiftUI doesn't re-render the View
class User {
	var firstName = "Bilbo"
	var lastName = "Baggins"
	
	init(firstName: String = "Bilbo", lastName: String = "Baggins") {
		self.firstName = firstName
		self.lastName = lastName
	}
}

struct Day36: View {
	@State private var user = User()
	
	var body: some View {
		VStack {
			Text("Your name is \(user.firstName) \(user.lastName).")
			
			TextField("First name", text: $user.firstName)
				.onSubmit {
					user = User(firstName: user.firstName, lastName: user.lastName)
				}
			TextField("Last name", text: $user.lastName)
				.onSubmit {
					user = User(firstName: user.firstName, lastName: user.lastName)
				}
		}
		.padding()
	}
}
*/

/*
@Observable
class User {
	var firstName = "Bilbo"
	var lastName = "Baggins"
}

//@State gives visibilty for reference changes
//@Observable gives visibility for class property changes
struct Day36: View {
	@State private var user = User()
	var body: some View {
		VStack {
			Text("Your name is \(user.firstName) \(user.lastName).")
			
			TextField("First name", text: $user.firstName)
			TextField("Last name", text: $user.lastName)
		}.padding()
	}
}
*/

/*
struct Day36: View {
	@State private var showingSheet = false
	var body: some View {
		Button("Show Sheet") {
			//showingSheet = true <- can be problematic if button
			//						is clickable when sheet shown
			showingSheet.toggle()	//safer
		}
		.sheet(isPresented: $showingSheet) {
			SecondView(name: "who dis?")
		}
	}
}

struct SecondView: View {
	@Environment(\.dismiss) var fooBar	//puts value of dismiss key in fooBar
	let name: String
	var body: some View {
		Button("Dismiss") {
			fooBar()
		}
	}
}
 */

/*
 //swipe to delete and edit functionality
struct Day36: View {
	@State private var numbers = [Int]()
	@State private var currentNumber = 1
	var body: some View {
		NavigationStack {
			VStack {
				List {
					ForEach(numbers, id: \.self) {
						Text("Row \($0)")
					}
					.onDelete(perform: removeRows)	//
					
				}
				
				Button("Add Number") {
					numbers.append(currentNumber)
					currentNumber += 1
					//print("\(currentNumber) and \(numbers)")
				}
			}
			//.onAppear { print(numbers)}
			.toolbar {
				EditButton()
			}
		}
		
	}
	
	func removeRows(at offsets: IndexSet) {
		numbers.remove(atOffsets: offsets)
	}
}
*/

/*
//using UserDefaults
struct Day36: View {
	//@State private var tapCount = 0
	@State private var tapCount = UserDefaults.standard.integer(forKey: "Tap")
	
	var body: some View {
		Button("Tap count: \(tapCount)") {
			tapCount += 1
			UserDefaults.standard.set(tapCount, forKey: "Tap")
		}
	}
}
 */

/*
struct Day36: View {
	@AppStorage("Tap") private var tapCount = 0
	@AppStorage("Tap2") private var tapCount2 : Int?
	
	var body: some View {
		Button("Tap count: \(tapCount)") {
			tapCount += 1
			print(tapCount)
			//print(UserDefaults.standard.dictionaryRepresentation())
		}
		Button("Tap count: \(tapCount2 ?? -1)") {
			tapCount2 = (tapCount2 ?? 0) + 1
		}
		
	}
}
*/

// Codable for using @AppStorage
struct User: Codable {
	let firstName: String
	let lastName: String
}

/*
 //encoding and decoding
struct Day36: View {
	@State private var user = User(firstName: "Taylor", lastName: "Swift")
	
	var body: some View {
		Button("Save User") {
			let encoder = JSONEncoder()
			
			if let data = try? encoder.encode(user) {
				UserDefaults.standard.set(data, forKey: "UserData")
			}
			
			print("")
		}
	}
}
 */

//using encoding and decoding to be able to use @AppStorage
struct Day36: View {
	@AppStorage("userKey") private var userData: Data?
	
	var body: some View {
		Button("Save") {
			let userCreated = User(firstName: "John", lastName: "Doe")
			userData = try? JSONEncoder().encode(userCreated)
			print(type(of: userData))
			print(userData ?? "nothing")
		}
		
		//userData is Data? type, so need to unwrap it
		Button("Load") {
			guard let data = userData else { return }
			guard let gotUser = try? JSONDecoder().decode(User.self, from: data) else { return }
			print(gotUser.firstName, gotUser.lastName)
			print(userData ?? "nothing")
		}
	}
}

//userData is the Data stored in UserDefaults
//we need to get it as User struct

#Preview {
    Day36()
}
