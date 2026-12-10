import Playgrounds

//Day 4 – Type annotations and checkpoint 2

#Playground {
	
	let name: String = "Joe"	//normal
	var score: Double = 0	//override default
	
	//Int, Double, Bool, String
	var albums: [String]		//Array
	var user: [String: String]	//Dictionary
	var books: Set<String>		//Set, no shorthand
	
	//creating empty arrays
	var teams: [String] = [String]()
	var cities: [String] = []
	
	//Type annotation helps separate declare & initialize
	let username: String	//declare
	//lots of code
	username = "@josph_johnsn"	//initialise
	
	
	//checkpoint 2
	let colors = ["Violet","Indigo","Blue","Red","Red"]
	print(colors.count)	//total item count
	let colorSet = Set(colors)
	print(colorSet.count)
}
