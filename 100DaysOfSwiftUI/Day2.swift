import Playgrounds

//Day 2 – Booleans, string interpolation, and checkpoint 1

#Playground {

	let goodDogs = true	//or false
	var isAuthenticated = false
	isAuthenticated = !isAuthenticated //now true
	
	var gameOver = false
	//methods for Boolean type
	gameOver.toggle() //toggles
	
	let name = "Joe"
	let age = 36
	let message = "\(name), you too old at \(age) to rebuild again"
	
	let anotherMessage = "whatcha do alone at " + String(age) + "?"
	
	//checkpoint 1
	var celsius = 10.0
	var fahrenheit = (celsius*9.0)/5.0 + 32.0
	var alsoFahrenheit = (celsius*9)/5 + 32
	print("\(celsius)°C is \(fahrenheit)°F")

}
