import Foundation

// Function to demonstrate stack allocation
func printNumber() {
    let number = 42 // 'number' is allocated on the stack
    print("Number \(number) is rolling on the stack.\n")
}

printNumber() // Output: 'Number 42 is rolling on the stack' (Stack storage example)
print("------------------------\n")





// Class demonstrating heap allocation and reference counting
class DogsName {
    var name: String

    // Initializer allocates the object on the heap
    init(name: String) {
        self.name = name
        print("The \(name) object has been initialized. It's now referenced on the heap.")
    }

    // Deinitializer removes the object from the heap when there are no more references
    deinit {
        print("The \(name) object has been deinitialized. It's no longer referenced on the heap.\n")
    }
}

// Example: Initialization and deinitialization (heap allocation and removal)

// Declare an optional reference variable
var sampleReference1: DogsName?

// Initialize the object, allocating it on the heap
sampleReference1 = DogsName(name: "Dawg")


print("\nNow, let's see how adding references affects the object in memory.")

// Declare additional reference variables
var sampleReference2: DogsName?
var sampleReference3: DogsName?

// Increase reference count by assigning the same object to new variables
sampleReference2 = sampleReference1
sampleReference3 = sampleReference1

print("\nNext, let's observe what happens when we reduce the number of references.")
 

// Decrease reference count by setting one of the references to nil
sampleReference3 = nil


print("\nDeinitialization step:") ///My Section
// Further decrease references until the object is deallocated
sampleReference1 = nil
sampleReference2 = nil

print("------------------------\n")
