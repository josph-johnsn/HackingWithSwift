import Playgrounds

//Day 7 – Functions, parameters, and return values

#Playground {
	//function definiton = declaration + body code
	//this function basically does nothing
	func someFunction(argLabel paraName: Int) -> Int {
		return paraName	//can skip return keyword
	}
	print(someFunction(argLabel: 5)) //function's call site
	
	func getUser() -> (String, String) {
		("Jack","Johnson")
	}
	let user = getUser()
	print(user.0 + " " + user.1)
	let (firstName, lastName) = getUser()
	print(firstName + " " + lastName)
	let (name, _) = getUser()	//_ to ignore value
	print(name)
}


