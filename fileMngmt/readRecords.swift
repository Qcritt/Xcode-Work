import Foundation
 
func readRecords() {
    let fileName = "addressBook.txt"
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
    let fileFullURL = documentsURL.appendingPathComponent(fileName)
    
    
    
    // Check if file exists
    guard FileManager.default.fileExists(atPath: fileFullURL.path) else {
        print("File does not exist at \(fileFullURL.path)")
        return
    }
    
    do {
        // Read the file content
        let fileContent = try String(contentsOf: fileFullURL, encoding: .utf8)
        
        // Split the content by newlines to get individual records
        let tableRecords = fileContent.split(separator: "\n")
        
        // Check if the file is empty
        guard !tableRecords.isEmpty else {
            print("The file is empty or doesn't contain any records. :(")
            return
        }
        
        //Creating table format manually
        
        // Define headers
        let headers = ["First Name", "Last Name", "Date of Birth", "Phone Number",
                       "Street Address", "City", "State", "Zip"]
        
        // Determine column widths dynamically
        var columnWidths = headers.map { $0.count }
        for record in tableRecords {
            let fields = record.split(separator: ",")
            for (i, field) in fields.enumerated() {
                if i < columnWidths.count {
                    columnWidths[i] = max(columnWidths[i], field.count)
                }
            }
        }
        
        // Add extra space between columns
        let extraSpacing = 5 // Adjust this value for more/less space
        
        // Print the header row with extra space
        var headerRow = ""
        for (i, header) in headers.enumerated() {
            let paddedHeader = header.padding(toLength: columnWidths[i] + extraSpacing, withPad: " ", startingAt: 0)
            headerRow += paddedHeader
        }
        print(headerRow)
        
        // Print a separator line
        print(String(repeating: "-", count: headerRow.count))
        
        // Print the table rows
        for record in tableRecords {
            let fields = record.split(separator: ",")
            var row = ""
            for (i, field) in fields.enumerated() {
                if i < columnWidths.count {
                    let paddedField = String(field).padding(toLength: columnWidths[i] + extraSpacing, withPad: " ", startingAt: 0)
                    row += paddedField
                }
            }
            print(row)
        }
    } catch {
        print("Error reading file: \(error)")
    }
}//
//  readRecords.swift
//  fileMngmt
//
//  Created by Grace Scott on 11/18/24.
//

