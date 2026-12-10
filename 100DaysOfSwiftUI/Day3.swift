import Playgrounds

//Day 3 – Arrays, dictionaries, sets, and enums

#Playground {
	
	//Array
	var beatles = ["John", "Paul", "George", "Ringo"]
	var temperatures = [25.3, 28.2, 26.4]
	
	print(temperatures[0])	//no check!
	beatles.append("Allen")
	
	var scores = Array<Int>()	//other syntax
	scores.append(32)
	scores.append(9)	//array now has two elements
	
	var alsoScores = [Int]()
	
	//array methods - remove, contains, sorted, reversed
	var arrayCount = beatles.count
	beatles.remove(at: 4)	//index
	beatles.removeAll()
	print(beatles.count)
	
	let movies = ["Casino Royale", "Spectre", "No Time To Die"]
	print(movies.contains("Frozen"))
	
	print(movies.sorted())
	print(movies.reversed())	//what exactly is Type
	
	//Dictionary
	let employee = [
		"name" : "Joe",
		"job" : "Dreamer",
		"location" : "Tutu"
	]
	
	//print(employee["name"])
	print(employee["job", default: "Unkown"])
	
	var heights = [String: Int]()
	heights["LeBron"] = 206	//adding element
	heights["O'Neal"] = 200
	heights["O'Neal"] = 216	//change value
	
	//Sets
	let actors = Set(["Denzel Washington", "Tom Cruise", "Nicolas Cage"])
	print(actors)
	//set is created from an array here
	var people = Set<String>()
	people.insert("Edris Elba")
	//Sets have much faster search
	
	//Enums
	enum Weekday {
		case monday
		case tuesday
		case wednesday
		case thursday
		case friday
	}
	var today = Weekday.monday
	today = .tuesday
	enum AlsoWeekday {
		case mon, tue, wed, thu, fri
	}
	
	
	
	
}
