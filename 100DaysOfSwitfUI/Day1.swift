import Playgrounds

//Day 1 – Variables, constants, strings, and numbers

#Playground {
	
	var greeting = "Hi there"
	
	var name = "Ted"
	name = "Robin"
	name = "Barney"
	
	let character = "FixedName"
	//character = "new"
	
	var playerName = "Roy"
	print(playerName)
	
	playerName = "Dani"
	print(playerName)
	
	//using emoji in string
	let filename = "paris.jpg"
	let result = "⭐️ You win! ⭐️"
	
	//escaping characters
	let quote = "then he tapped us all \"a\" out"
	let anotherQuote = "then he tapped us all 'a' out"
	
	let movie = """
	this creates a multi line string
		the last triple quotes dictates offset
	"""	//this dictates the offset
	
	print(movie.count)
	
	print(playerName.uppercased())
	print(movie.hasPrefix("this")) //checks start of string
	print(movie.hasSuffix("set")) //checks last
	
	let score = 50
	let reallyBig = 100_000_000
	
	let lowerScore = score + 10
	var counter = 10
	counter += 10
	print(counter)
	
	// methods of the Int struct
	let number = 120
	print(number.isMultiple(of: 5))
	
	let double = 0.1 + 0.2
	print(double)
	//fixed vs floating point
	
	let a = 1	//Int
	let b = 2.0 //Double
	//let c = a + b		error: mixing data types
	
	let c = a + Int(b)
	let d = Double(a) + b
	print(c, d)
}
