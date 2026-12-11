import Playgrounds

//Day 14 – Optionals, nil coalescing, and checkpoint 9

#Playground {
	func square(number: Int) {
		print(number * number)
	}
	var number: Int? = nil
	//if let wrappedNumber = number	|
	//if let number = number		|-- equivalent
	//if let number					|
	if let wrappedNumber = number {
		square(number: wrappedNumber)
	} else {	//code for nil condition
		print("this is nil")
	}
	if let number {
		square(number: number)
	}
	
	guard let number = number else {
		//code for nil condition
		return
	}
	//unwrapped value available everywhere
	//instead of only in condition block
	square(number: number)
	
	let input = ""
	let realNumber: Int = Int(input) ?? 0	//not an optional

	struct Comic {
		let title: String
		let artist: String?	//for optional chaining
	}
	var comic: Comic? = nil
	let artistName = comic?.artist?.first?.uppercased() ?? "A"
	//1. optional binding (if let/guard let)
	//2. nil coalescing operator (??)
	//3. optional chaining (?.)
	
	//use try? when not concerned with error details
	enum UserError: Error {
		case networkFailed
	}
	func getUser(id: Int) throws -> String {
		throw UserError.networkFailed
	}
	if let user1 = try? getUser(id: 42) {
		print("got user \(user1)")
	}
	guard let user2 = try? getUser(id: 43) else { return }
	print("got user \(user2)")
	
	let user3 = try? getUser(id: 44)	//String?
	let user = (try? getUser(id: 45)) ?? "Who?"	//String
	
	
	//checkpoint 9
	func getRandomInt(from array: [Int]?) -> Int {
		return array?.randomElement() ?? Int.random(in: 1...100)
	}
}
