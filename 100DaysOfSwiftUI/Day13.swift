import Playgrounds

//Day 13 – Protocols, extensions, and checkpoint 8

#Playground {
	
	//we define capability in a protocol
	protocol Vehicle {
		func estimateTime(for distance: Int) -> Int
		func travel(distance: Int)
	}
	//implementation of protocol capability/conformance
	struct Car: Vehicle {
		func estimateTime(for distance: Int) -> Int {
			distance / 50
		}
		func travel(distance: Int) {
			print("I'm driving \(distance)km.")
		}
	}
	
	//protocols enable us to create this function
	//parameter can be anything conforming to Vehicle
	//be it car, train, bus, whatever
	func commute(distance: Int, using vehicle: Vehicle) {
		//code here
	}
	
	//opaque return types
	// syntax is 'some' Protocol
	
	
	
}

//extensions - extend functionality of types
//methods and computed properties only

//lets us get have memberwise initiliaser & custom
struct Book {
	let title: String
	let pageCount: Int
}
let lotr = Book(title: "LOTR", pageCount: 300)

extension Book {
	init(title: String) {
		self.init(title: title,
				  pageCount: title.count + 100)
	}
}

let myBook = Book(title: "myBook")

protocol Person {
	var name: String {get}
	func sayHello()
}

extension Person {
	func sayHello() {
		print("implementation in a protocol!")
	}
}

//checkpoint 8
protocol Building {
	var noOfRooms: Int {get}
	var cost: Int {get set}
	var agentName: String {get set}
	func summarizeSale()
}

struct House : Building {
	let noOfRooms: Int
	var cost: Int
	var agentName: String
	
	func summarizeSale() {
		print("\(agentName) sold building with \(noOfRooms) rooms for $\(cost).")
	}
}

struct Office : Building {
	let noOfRooms: Int
	var cost: Int
	var agentName: String
	
	func summarizeSale() {
		print("\(agentName) sold building with \(noOfRooms) rooms for $\(cost).")
	}
}
