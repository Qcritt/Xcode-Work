import Foundation

func appendRecords() {
    //specifies name of document we'll be appending to
    let fileName = "addressBook.txt"
    
    // Get the URL for the documents directory
    let fileManager = FileManager.default
    guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
        print("Could not find documents directory")
        return
    }

    // Create the file URL
    let fileURL = documentsDirectory.appendingPathComponent(fileName)

    //text to be appended:
    let text =
        "\nCount,von Count,1972-11-13,2125556666,123 Sesame Street,New York,NY,10023\nGeorge,MacDonald,1824-12-10,8130029121,255 S King Street,Seattle,WA,98104\nKermit,The Frog,1955-04-20,2022081631,1600 Pennsylvania Ave NW,Washington,D.C.,20500\nJenny,Tutone,1981-12-11,6128675309,550 Madison Ave Fl 24,New York,NY,10022\nDavis J,Jones,1980-02-11,2185023990,171 Brentwood Dr,Akron,OH,20993"
        
    
    // Append the text to the file
    do {
        // First check if the file exists
        if !fileManager.fileExists(atPath: fileURL.path) {
            // If not, create an empty file
            try "newly created foilable".write(to: fileURL, atomically: true, encoding: .utf8)
        }
        
        // Append the new text
        let fileHandle = try FileHandle(forWritingTo: fileURL)
        fileHandle.seekToEndOfFile() // Move to the end of the file
        if let data = text.data(using: .utf8) {

            fileHandle.write(data) // Write the new data
        }
        fileHandle.closeFile() // Close the file handle
        print("Text appended successfully!")

    } catch {
        print("Error appending to file: \(error)")
    }
}//
//  appendRecords.swift
//  fileMngmt
//
//  Created by Grace Scott on 11/18/24.
//

