//
//  testData.swift
//  FileMngmt2
//
//  Created by Quincy Crittendon on 11/18/24.
//

import Foundation

func createWriteTextFile3() {
    // Specify the file name and directory
    let fileName = "testDocument.txt"  // Use .txt extension for a plain text file
    let filePath = "/Users/quincycrittendon/Desktop/fileMngmt/"  // Directory path
    
    // Get the file manager
    let fileManager = FileManager.default
    
    // Check if the directory exists, if not, create it
    if !fileManager.fileExists(atPath: filePath) {
        do {
            // Create the directory if it doesn't exist
            try fileManager.createDirectory(atPath: filePath, withIntermediateDirectories: true, attributes: nil)
            print("Directory created at: \(filePath)")
        } catch {
            print("Error creating directory: \(error)")
            return
        }
    }
    
    // Create the full file URL by appending the file name to the directory path
    let fileFullURL = URL(fileURLWithPath: filePath).appendingPathComponent(fileName)
    
    // Define the records that you want to write into the text file
    let records = [
        "John,Doe,1990-01-01,555-1234,123 Elm St,Springfield,IL,62701",
        "Jane,Smith,1985-02-14,555-5678,456 Oak St,Chicago,IL,60601",
        "James,Johnson,1978-03-22,555-8765,789 Pine St,Peoria,IL,61601",
        "Mary,Brown,1992-04-12,555-4321,135 Maple St,Decatur,IL,62521",
        "Michael,Williams,1983-05-23,555-6789,246 Birch St,Rockford,IL,61101",
        "Linda,Jones,1975-06-30,555-9876,357 Cedar St,Normal,IL,61761",
        "David,Miller,1980-07-15,555-3456,468 Willow St,Champaign,IL,61820",
        "Elizabeth,Davis,1995-08-10,555-5432,579 Redwood St,Carbondale,IL,62901",
        "William,Garcia,1988-09-20,555-6543,680 Pinewood St,Mattoon,IL,61938",
        "Sarah,Martinez,1991-10-25,555-7654,791 Aspen St,Taylorville,IL,62568"
    ]
    
    // Combine the records into a single string, each record separated by a newline
    let data = records.joined(separator: "\n")
    
    // Attempt to write the data to the file
    do {
        // Write the data to the text file (will overwrite if the file exists)
        try data.write(to: fileFullURL, atomically: true, encoding: .utf8)
        print("Text file created and written @ \(fileFullURL.path)")
    } catch {
        // Handle any errors if writing fails
        print("Error writing to file: \(error)")
    }
}
struct MainApp {
    static func main() {
        // Call the function within the main entry point
        createWriteTextFile3()
    }
}
