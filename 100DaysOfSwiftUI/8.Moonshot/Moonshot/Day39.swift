//
//  Day39.swift
//  Moonshot
//
//  Created by Joseph on 19/12/26.
//

import SwiftUI

struct User: Codable {
	let name: String
	let address: Address
}

struct Address: Codable {
	let street: String
	let city: String
}

struct Day39: View {
   /*var body: some View {
		Image(.example)
			.resizable()
			//.scaledToFit()
			.scaledToFill()
			.frame(width: 300, height: 300)
			//.clipped()
			.containerRelativeFrame(.horizontal) { size, axis in
				size * 0.8
			}
	}*/
   /*var body: some View {
	ScrollView(.horizontal) {
		LazyHStack(spacing: 10) {
			ForEach(0..<100) {
				Text("Item \($0)")
					.font(.title)
			}
		}
		//.frame(maxWidth: .infinity)
	}
} */
   /* var body: some View {
	NavigationStack {
		/*NavigationLink("Tap Me") {
			Text("Detail View")
		}*/
		/*NavigationLink {
			Text("Detail View")
		} label: {
			VStack {
				Text("This is the label")
				Text("So is this")
				Image(systemName: "face.smiling")
			}
			.font(.largeTitle)
		}*/
		List(0..<100) { row in
			NavigationLink("Row \(row)") {
				Text("Detail \(row)")
			}
		}
		.navigationTitle("SwiftUI")
	}
} */
   /*var body: some View {
	Button("Decode JSON") {
		let input = """
		{
			"name": "Taylor Swift",
			"address": {
				"street": "555, Taylor Swift Avenue",
				"city": "Nashville"
			}
		}
		"""
		
		let data = Data(input.utf8)	//JSON requires UTF8
		let decoder = JSONDecoder()
		if let user = try? decoder.decode(User.self, from: data) {
			print(user.address.street)
		}
	}
}*/
	
	//an array to define gridlayout i.e no. of columns or rows
	let layout = [
		GridItem(.fixed(80)),
		GridItem(.fixed(80)),
		GridItem(.fixed(80))
	]
	
	let adaptiveLayout = [
		GridItem(.adaptive(minimum: 80, maximum: 120)),
	]	//the , is Swift feature
	
	var body: some View {
		ScrollView {
			//LazyHGrid(rows: adaptiveLayout) {
			LazyVGrid(columns: adaptiveLayout) {
				ForEach(0..<1000) {
					Text("Item \($0)")
				}
			}
		}
	}
}

#Preview {
    Day39()
}
