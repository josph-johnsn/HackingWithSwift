import Playgrounds

//Day 12 – Classes, inheritance, and checkpoint 7

#Playground {
	//base class
	class Employee {
		let hours: Int
		func work() {
			print("I work for \(hours)")
		}
		init(hours: Int) {
			self.hours = hours
		}
	}
	//inheritance and overriding parent methods
	class Developer: Employee {
		override func work() {
			print("I code for \(hours)")
		}
	}
	
	class Vehicle {
		let isElectric: Bool
		init(isElectric: Bool) {
			self.isElectric = isElectric
		}
	}
	//this init needs to call parent's init
	class Car: Vehicle {
		let isConvertible: Bool
		init(isElectric: Bool, isConvertible: Bool) {
			self.isConvertible = isConvertible
			super.init(isElectric: isElectric)
		}
	}
	
	//deep copy to get a new instance rather than
	//referencing same underlying data
	class User {
		var username = "Anonymous"
		func copy() -> User {	//performs deep copy
			let newUser = User()
			newUser.username = username
			return newUser
		}
	}
	var user1 = User()
	var user2 = user1
	user1.username = "Joe"	//user2 is also Joe
	var user3 = user1.copy()
	print(user3.username)
	user3.username = "Copied Joe"
	print(user1.username)
	print(user2.username)
	print(user3.username)
	
	//deinit - called when last reference instance is destroyed
	class Thing {
		let id: Int
		init(id: Int) {
			self.id = id
			print("Thing \(id) materialised")
		}
		deinit {
			print("Thing \(id) is thrown away")
		}
	}
	for i in 1...3 {
		let thing = Thing(id: i)
		print("Thing \(thing.id) being used")
	}
	
	//checkpoint 7
	class Animal {
		var legs: Int
		init(legs: Int) {
			self.legs = legs
		}
	}
	
	class Dog: Animal {
		func speak() {
			print("Barking")
		}
	}
	class Corgi: Dog {
		override func speak() {
			print("Corgi barking")
		}
	}
	class Poodle: Dog {
		override func speak() {
			print("Poodle barking")
		}
	}
	
	class Cat: Animal {
		var isTame: Bool
		func speak() {
			print("Meowing")
		}
		init(legs:Int, isTame: Bool) {
			self.isTame = isTame
			super.init(legs: legs)
		}
	}
	class Persian: Cat {
		override func speak() {
			print("Persian meowing")
		}
	}
	class Lion: Cat {
		override func speak() {
			print("Lion meowing?")
		}
	}
}


