import AVFoundation
import Cocoa

// Main class to handle the camera view and capture functionality
class CameraViewController: NSViewController {
    var videoSession: AVCaptureSession? // Manages the flow of data from input devices (webcam)
    var previewLayer: AVCaptureVideoPreviewLayer? // Layer to show live video feed from the camera
    var photoOutput: AVCapturePhotoOutput? // Used to capture photos from the camera
    var imageView: NSImageView! // Image view to display the captured photo

    override func viewDidLoad() {
        super.viewDidLoad()
        view.wantsLayer = true // Enables the view to use a backing layer for better graphics rendering
        setupCamera() // Initializes the camera session and configurations
        setupCaptureButton() // Creates and adds a button to capture photos
        setupImageView() // Sets up the view for displaying the captured image
    }

    func setupCamera() {
        // Initialize the camera session
        videoSession = AVCaptureSession()
        
        // Try to find a built-in webcam
        guard let discoverySession = AVCaptureDevice.DiscoverySession(
            deviceTypes: [.builtInWideAngleCamera], // Specifies the type of camera (e.g., wide angle)
            mediaType: .video, // Specifies media type (video in this case)
            position: .unspecified // Finds any available camera
        ).devices.first else {
            print("---> No webcam found")
            return
        }

        do {
            // Attempt to add the webcam as an input to the session
            let webcamInput = try AVCaptureDeviceInput(device: discoverySession)
            if videoSession?.canAddInput(webcamInput) == true {
                videoSession?.addInput(webcamInput)
                print("---> Adding webcam input")
            }

            // Set up the output for capturing photos
            photoOutput = AVCapturePhotoOutput()
            if let photoOutput = photoOutput, videoSession?.canAddOutput(photoOutput) == true {
                videoSession?.addOutput(photoOutput)
            } else {
                print("---> Error: Could not add photoOutput to session")
                return
            }

            // Set up the preview layer to show the video feed in the view
            previewLayer = AVCaptureVideoPreviewLayer(session: videoSession!)
            previewLayer?.videoGravity = .resizeAspectFill // Fills the view without distortion
            previewLayer?.frame = view.layer?.bounds ?? .zero
            view.layer?.addSublayer(previewLayer!) // Adds the preview layer to the view

            videoSession?.startRunning() // Starts capturing video from the camera
        } catch {
            print("---> Error adding webcam: \(error.localizedDescription)")
            return
        }
    }

    func setupImageView() {
        // Sets the dimensions and position for the image view to display captured photos
        let imageViewWidth: CGFloat = 200 // Adjust width as needed
        let imageViewHeight: CGFloat = 150 // Adjust height as needed
        imageView = NSImageView(frame: NSRect(x: view.bounds.width - imageViewWidth - 20, // 20 points from the right
            y: 20, // 20 points from the bottom
            width: imageViewWidth,
            height: imageViewHeight))
        imageView.imageScaling = .scaleAxesIndependently // Sets scaling mode for the image
        imageView.wantsLayer = true
        view.addSubview(imageView) // Adds the image view to the main view
    }

    func setupCaptureButton() {
        // Creates a button for capturing photos
        let captureButton = NSButton(title: "Capture Photo", target: self, action: #selector(capturePhoto))
        captureButton.frame = NSRect(x: 20, y: 20, width: 100, height: 30) // Position and size of the button
        view.addSubview(captureButton) // Adds the button to the view
    }

    @objc func capturePhoto() {
        // Captures a photo when the capture button is clicked
        guard let photoOutput = photoOutput else {
            print("---> Error: photoOutput is nil")
            return
        }
        
        // Sets the format for the photo to be captured
        let settings = AVCapturePhotoSettings(format: [AVVideoCodecKey: AVVideoCodecType.jpeg])
        photoOutput.capturePhoto(with: settings, delegate: self) // Captures the photo
    }

    override func viewDidLayout() {
        super.viewDidLayout()
        // Ensures the preview layer resizes with the view
        previewLayer?.frame = view.bounds
    }
}

// Extends CameraViewController to handle photo capture and processing
extension CameraViewController: AVCapturePhotoCaptureDelegate {
    // Called when photo capture is complete
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        if let error = error {
            print("---> Error processing photo: \(error.localizedDescription)")
            return
        }
        
        // Extracts the image data from the captured photo
        guard let imageData = photo.fileDataRepresentation() else {
            print("---> Error: Could not retrieve image data")
            return
        }
        
        // Creates an NSImage from the captured data
        guard let capturedImage = NSImage(data: imageData) else {
            print("---> Error: Could not create NSImage from data")
            return
        }
        
        print("Photo captured successfully.")
        
        // Displays the captured image immediately in the image view
        DispatchQueue.main.async { [weak self] in
            self?.imageView.image = capturedImage
        }
        
        // Saves the captured image if the user chooses to save it
        DispatchQueue.main.async { [weak self] in
            let savePanel = NSSavePanel()
            if #available(macOS 12.0, *) {
                savePanel.allowedContentTypes = [.png] // Restricts save type to PNG
            } else {
                savePanel.allowedFileTypes = ["png"] // Fallback for older macOS versions
            }
            savePanel.begin { response in
                if response == .OK, let url = savePanel.url {
                    self?.saveImage(capturedImage, to: url) // Saves the image to the selected path
                    print("Image saved to: \(url.path)")
                } else {
                    print("---> Save cancelled or failed.")
                }
            }
        }
    }

    // Helper function to save an NSImage as a PNG file
    func saveImage(_ image: NSImage, to url: URL) {
        // Converts the NSImage to PNG data
        guard let data = image.tiffRepresentation,
              let bitmapRep = NSBitmapImageRep(data: data),
              let pngData = bitmapRep.representation(using: .png, properties: [:]) else {
            print("---> Error: Failed to convert image to PNG format")
            return
        }
        
        do {
            try pngData.write(to: url) // Writes the data to the chosen file path
            print("Image successfully saved to \(url.path)")
        } catch {
            print("Error saving image: \(error.localizedDescription)")
        }
    }
}

// Main application setup: creates a window and sets the view controller
let app = NSApplication.shared
let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 640, height: 480),
                      styleMask: [.titled, .closable, .resizable],
                      backing: .buffered,
                      defer: false)
window.center() // Centers the window on the screen
window.title = "Webcam Feed" // Sets the window title
window.makeKeyAndOrderFront(nil) // Brings the window to the front
window.contentViewController = CameraViewController() // Sets CameraViewController as the main content

app.run() // Runs the app
 
