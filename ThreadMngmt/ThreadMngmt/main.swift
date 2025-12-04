import Foundation

// Task class that defines a specific task for each thread
class Task {
    let taskName: String
    //let defines a constant property such a string
    //taskName is the variable for the task
    
    //init inializing the task with a name
    init(name: String) {
        self.taskName = name
    }

    // Method to perform the task
    func performTask() {
        print("\(taskName) is starting.")
        // Simulate work with sleep (1 second for demo purposes)
        Thread.sleep(forTimeInterval: 1)
        print("\(taskName) is done.")
    }
}

// Thread Manager that manages the threads and synchronization
class ThreadManager {

    private let lock = NSLock() // Lock for thread synchronization
    //It ensures that only one thread executes a critical section of code at a time

    //Method is used for setting up and starting the threads
    //creates array of tasks object that will be each given a name and represents the task that each thread will execute.
    func startThreads() {
        let tasks = [
            Task(name: "Task 1"),
            Task(name: "Task 2"),
            Task(name: "Task 3"),
            Task(name: "Task 4"),
            Task(name: "Task 5")
        ]

        // Create threads for each task
        //task.enumerated creates and index and a task for each task
        let threads = tasks.enumerated().map { (index, task) -> Thread in
            let thread = Thread {
                self.lock.lock() // Synchronize access // locks the execution
                task.performTask()// performs the the task thats being executed
                self.lock.unlock() // Release access //unlocks after the task has been executed so the next one can start
            }
            thread.name = "Thread \(index + 1)"
            return thread
        }

        // Set thread priorities (lower value means higher priority)
        // higher value means higher priority and who gets the CPU team
        threads[0].threadPriority = 0.2 // Lower priority
        threads[1].threadPriority = 0.8 // Higher priority
        threads[2].threadPriority = 0.5 // Medium priority

        // Start all threads in sequence
        for thread in threads {
            thread.start()
            // starts all threads to be executed but how long that takes actually depends on CPU and any other affecting variables.
        }
        // Wait for all threads to finish
        for thread in threads {
            thread.join()
            // join makes sure all programs are finished before it does anything
            
            // without this the main program will continue to execute all thread which results in unpredictable results
        }
    }
}

// Extension to allow threads to join (wait until they finish)
extension Thread {
    func join() {
        while !self.isFinished {
            Thread.sleep(forTimeInterval: 0.1)
        }
    }
}

// Main program execution
let threadManager = ThreadManager()
threadManager.startThreads()
