import Playgrounds

//Day 7 – Functions, parameters, and return values

#Playground {
	func greeting(message: String = "hello ", to name: String) {
		print(message + name)
	}
	//1.define possible errors
	//2.indicate function can trigger error
	//3.syntax for calling such functions
	enum PasswordError: Error {			//1
		case short, obvious
	}
										//2
	func checkPassword(_ password: String) throws -> String {
		if password.count < 5 {
			throw PasswordError.short	//where function exits
		}								//handled elsewhere
		if password == "12345" {
			throw PasswordError.obvious
		}
		if password.count < 8 {
			return "OK"
		} else if password.count < 10 {
			return "Good"
		} else {
			return "Excellent"
		}
	}
										//3
	do {
		let result = try checkPassword("asdhfkd")
		print("password rating: \(result)")
	} catch {
		print("this catches/handles all errors by checkPassword()")
	}
	
	let string = "12345"
	do {
		let result = try checkPassword(string)
		print("password rating: \(result)")
	} catch PasswordError.short {
		print("short password")
	} catch PasswordError.obvious {
		print("its 12345!")
	} catch {			//requirement even if it never runs
		print("error")
	}
	//last catch can be avoided if we change function signature
	//func checkPassword(_ password: String) throws(PasswordError) -> String
	
	//checkpoint 4
	enum NumberError: Error {
		case outOfBounds, noRoot
	}
	func sqrtOf(_ number: Int) throws -> Int {
		switch number {
		case ...0 :
			throw NumberError.outOfBounds
		case 10_001... :
			throw NumberError.outOfBounds
		default:
			var rootNum = 0
			//while rootNum <= number {   my inefficient condition
			while rootNum * rootNum <= number {
				if rootNum * rootNum == number {
					return rootNum
				}
				rootNum += 1
			}
			throw NumberError.noRoot
		}
	}
	
	for num in 0...110 {
		do {
			let result = try sqrtOf(num)
			print("\(num): Sqrt is \(result)")
		} catch NumberError.noRoot {
			print("\(num): No root")
		} catch NumberError.outOfBounds {
			print("\(num): Out of bounds")
		}
	}
	
}


