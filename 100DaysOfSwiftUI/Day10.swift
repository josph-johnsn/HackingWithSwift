import Playgrounds

//Day 10 – Structs, computed properties, and property observers

#Playground {
	
	struct Employee {
		let name: String
		var vacationRemaining: Int
		//function changes property
		mutating func takeVacation(days: Int) {
			if vacationRemaining > days {
				vacationRemaining -= days
				print("Imma go now")
				print("days left: \(vacationRemaining)")
			} else {
				print("life suuucks")
			}
		}
	}
	
	var agrippa = Employee(name: "Marcus Agrippa", vacationRemaining: 40)
	//actual init being called
	var alsoAgrippa = Employee.init(name: "Marcus Agrippa", vacationRemaining: 40)
	agrippa.takeVacation(days: 30)
	
	//getters and setters
	struct trackedEmployee {
		let name: String
		var vacationAllotted = 20
		var vacationTaken = 0
		var vacationRemaining : Int {	//read-only computed property
			vacationAllotted - vacationTaken		//automatic getter
		}
		var editableVacationRemaining : Int {
			get {
				vacationAllotted - vacationTaken
			}
			set {
				vacationAllotted = vacationTaken + newValue
			}
		}
	}
	
	var aurelius = trackedEmployee(name: "Marcus Aurelius")
	aurelius.vacationTaken += 4
	aurelius.editableVacationRemaining = 5
	print(aurelius.vacationAllotted)
	
	//property observers - bad example, i know
	struct Game {
		var score = 0 {
			willSet {	//before value changes
				print("Changing score: \(score) -> \(newValue)")
			}
			didSet {	//after value changes
				print("Score updated: \(oldValue) -> \(score)")
			}
		}
	}
	
	var game = Game()
	game.score = 8
	
	//initializers
	struct Player {
		let name: String
		let number: Int
		
		init(name: String, number: Int) {
			self.name = name
			self.number = number
		}	//we had to specify because we have custom init too
		
		init(name: String) {
			self.name = name
			self.number = Int.random(in: 1...10)
		}	//our custom init
	}
	//automatic memberwise intializer by Swift
	let player1 = Player(name: "Test", number: 3)
	let player2 = Player(name: "Random")
	//methods can only be called after ALL properties
	//have value
	
}


