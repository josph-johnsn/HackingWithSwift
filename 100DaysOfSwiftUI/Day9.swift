import Playgrounds

//Day 9 – Closures, passing functions into functions, and checkpoint 5

#Playground {
	func greet() {
		print("hi")
	}
	greet()
	var anotherGreet: () -> Void = greet
	anotherGreet()
	
	let sayHi = {
		print("hi")
	}
	sayHi()
	
	let sayHello = { (name: String) -> String in
		"Hi \(name)"
	}
	print(sayHello("joe"))
	//functions are just a special type of closures
	
	//passing closure as parameter
	let team = ["Gloria", "Suzanne", "Piper", "Tiffany", "Tasha"]
	let capTeam = team.sorted(by: { (name1: String, name2: String) -> Bool in
		if name1 == "Suzanne" {
			return true
		} else if name2 == "Suzanne" {
			return false
		}
		return name1 < name2
	})
	//type inference of parameters & return value
	//let capTeam = team.sorted(by: { name1, name2 in
	
	//trailing closure syntax
	let trailTeam = team.sorted { name1, name2 in
		if name1 == "Suzanne" {
			return true
		} else if name2 == "Suzanne" {
			return false
		}
		return name1 < name2
	}
	
	//shorthand syntax
	//let capTeam = = team.sorted {
	//	if $0 == "Suzanne"    $0-first parameter and so on
	
	//for simple reverse sort
	let revTeam = team.sorted {
		return $0 > $1
	}
	//skip return
	let shortRevTeam = team.sorted { $0 > $1 }
	//using String specific > operator
	//but not trailing closure syntax
	let shortestRevTeam = team.sorted(by: >)

	func makeArray(size: Int, using generator: () -> Int) -> [Int] {
		var numbers = [Int]()
		for _ in 0..<size {
			let newNumber = generator()	//where param function is called
			numbers.append(newNumber)
		}
		return numbers
	}
	
	//passing unnamed closure as parameter
	//trailing closure syntax
	let rolls = makeArray(size: 50) {
		Int.random(in: 1...20)
	}
	//passing named function as parameter
	//passing a function reference
	func generateNumber() -> Int {
		Int.random(in: 1...20)
	}
	let newRolls = makeArray(size: 50, using: generateNumber)
	//argument label of first trailing closure is omitted
	
	//checkpoint 5
	let luckyNumbers = [7, 4, 38, 21, 16, 15, 12, 33, 31, 49]
	
	let mapped = 	luckyNumbers.filter { !$0.isMultiple(of: 2) }
								.sorted()
								.map { "\($0) is a lucky number" }
	for item in mapped { print(item) }
	
}


