//
//  TaskDetailViewController.swift
//  ScavengerHunt
//
//  Created by Ena  on 9/7/26.
//

import UIKit
import PhotosUI
import MapKit

class TaskDetailViewController: UIViewController, PHPickerViewControllerDelegate, MKMapViewDelegate {

    var task: Task?
    var onTaskUpdated: ((Task) -> Void)?

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var completeLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()

        navigationController?.setNavigationBarHidden(false, animated: false)

        mapView.delegate = self
        guard let task = task else { return }

        titleLabel.text = task.title
        descriptionLabel.text = task.description

        completeLabel.text = task.isCompleted ? "Completed" : "Incomplete"
        completeLabel.textColor = task.isCompleted ? .systemGreen : .systemRed

        if let location = task.location {
            addMapAnnotation(at: location)
        }
    }

    // MARK: - Add Photo
    @IBAction func addPhotoTapped(_ sender: Any) {
        var config = PHPickerConfiguration(photoLibrary: .shared())
        config.filter = .images
        config.selectionLimit = 1

        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        present(picker, animated: true)
    }

    // MARK: - View Photo
    @IBAction func viewPhotoTapped(_ sender: Any) {
        guard let image = task?.image else {
            let alert = UIAlertController(title: "No Photo", message: "Please add a photo first.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        performSegue(withIdentifier: "showFullImage", sender: image)
    }

    // MARK: - Photo Picker
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        dismiss(animated: true)
        
        guard let provider = results.first?.itemProvider else { return }
        
        // Load the image
        if provider.canLoadObject(ofClass: UIImage.self) {
            provider.loadObject(ofClass: UIImage.self) { [weak self] image, error in
                guard let self = self else { return }
                guard let uiImage = image as? UIImage else { return }
                
                DispatchQueue.main.async {
                    self.task?.image = uiImage
                    self.task?.isCompleted = true
                    
                    self.completeLabel.text = "Completed"
                    self.completeLabel.textColor = .systemGreen
                    
                    if let updatedTask = self.task {
                        self.onTaskUpdated?(updatedTask)
                    }
                }
            }
        }
        
        // Assign Florida locations based on which simulator photo was picked
        provider.loadFileRepresentation(forTypeIdentifier: "public.jpeg") { [weak self] url, error in
            guard let self = self else { return }
            guard let url = url else { return }
            
            let name = url.lastPathComponent.lowercased()
            
            DispatchQueue.main.async {
                
                // IMG_0001 → Okeeheelee Park
                if name.contains("0001") {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.6599, longitude: -80.1606)
                }
                
                // IMG_0002 → Wakodahatchee Wetlands
                else if name.contains("0002") {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.4583, longitude: -80.1528)
                }
                
                // IMG_0003 → Riverbend Park
                else if name.contains("0003") {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.9487, longitude: -80.1549)
                }
                
                // IMG_0004 → Loxahatchee Groves Park
                else if name.contains("0004") {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.6830, longitude: -80.2790)
                }
                
                // IMG_0005 → Mounts Botanical Garden
                else if name.contains("0005") {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.6993, longitude: -80.0942)
                }
                
                // Fallback
                else {
                    self.task?.location = CLLocationCoordinate2D(latitude: 26.6599, longitude: -80.1606)
                }
                
                if let location = self.task?.location {
                    self.addMapAnnotation(at: location)
                }
            }
        }
    }
    
    // MARK: - Map Annotation
    func addMapAnnotation(at coordinate: CLLocationCoordinate2D) {
        mapView.removeAnnotations(mapView.annotations)

        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        annotation.title = "Photo Location"
        mapView.addAnnotation(annotation)

        let region = MKCoordinateRegion(center: coordinate,
                                        latitudinalMeters: 300,
                                        longitudinalMeters: 300)
        mapView.setRegion(region, animated: true)
    }

    // MARK: - Custom Pin Thumbnail
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        let identifier = "PhotoPin"

        var view = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
        if view == nil {
            view = MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            view?.canShowCallout = true
        } else {
            view?.annotation = annotation
        }

        if let image = task?.image {
            let resized = UIGraphicsImageRenderer(size: CGSize(width: 50, height: 50)).image { _ in
                image.draw(in: CGRect(origin: .zero, size: CGSize(width: 50, height: 50)))
            }
            view?.image = resized
        }

        let button = UIButton(type: .detailDisclosure)
        view?.rightCalloutAccessoryView = button

        return view
    }

    // MARK: - Tap Pin → Full Image
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView,
                 calloutAccessoryControlTapped control: UIControl) {

        performSegue(withIdentifier: "showFullImage", sender: task?.image)
    }

    // MARK: - Prepare for Full Image Segue
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showFullImage" {
            let vc = segue.destination as! FullImageViewController
            vc.image = sender as? UIImage
        }
    }
}
