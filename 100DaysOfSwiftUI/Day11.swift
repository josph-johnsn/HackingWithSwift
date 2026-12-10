import Playgrounds

//Day 11 – Access control, static properties and methods, and checkpoint 6

#Playground {
	
	//private - within scope only
	//fileprivate -  within file only
	//public - anyone
	//private(set) - only writing is not allowed
	struct BankAccount {
		private var funds = 0	//prevents outside access
		mutating func deposit(amount: Int) {
			funds += amount
		}
		mutating func withdraw(amount: Int) -> Bool {
			//code
			return true
		}
	}
	
	//static - belonging to struct type itself
	struct Person {
		let name: String
		let surname: String
		//this is available without needing a struct instance
		static let individual = Person(name: "John", surname: "Doe")
	}
	
	//checkpoint 6
	struct Car {
		let model: String
		let noOfSeats: Int
		private(set) var currentGear: Int {
			didSet {
				if (oldValue != currentGear) {	//checking changes
					print("Gear: \(oldValue) -> \(currentGear)")
				} else {
					print("Reached limit")
				}
			}
		}
		
		enum GearDirection {
			case up, down
		}
		mutating func changeGear(direction: GearDirection) {
			switch direction {
			case .up:
				if currentGear < 10 {
					currentGear += 1
				} else {
					currentGear = 10
				}
			case .down:
				if currentGear > 1 {
					currentGear -= 1
				} else {
					currentGear = 1
				}
			}
		}
		
		init(model: String, noOfSeats: Int) {
			self.model = model
			self.noOfSeats = noOfSeats
			self.currentGear = Int.random(in: 1...10)
			print("Created \(model) with \(noOfSeats) seats")
		}
	}
	//
	var newCar = Car(model: "Model 3", noOfSeats: 5)
	newCar.changeGear(direction: .up)
	print("\(newCar.model) is at gear \(newCar.currentGear)")
	newCar.changeGear(direction: .up)
	print("\(newCar.model) is at gear \(newCar.currentGear)")
	newCar.changeGear(direction: .down)
	print("\(newCar.model) is at gear \(newCar.currentGear)")
}


