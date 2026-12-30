//
//  Task.swift
//  ScavengerHunt
//
//  Created by Ena  on 9/7/26.
//
import UIKit
import CoreLocation

struct Task {
    var title: String
    var description: String
    var isCompleted: Bool = false

    // Photo the user adds
    var image: UIImage? = nil

    // Location for the map (starts empty, set AFTER photo selection)
    var location: CLLocationCoordinate2D? = nil
}

// SAMPLE TASKS WITHOUT DEFAULT LOCATIONS
let sampleTasks: [Task] = [
    Task(
        title: "Find a tree",
        description: "Take a photo of any tree.",
        location: nil
    ),
    Task(
        title: "Find a car",
        description: "Take a photo of a parked car.",
        location: nil
    ),
    Task(
        title: "Find water",
        description: "Take a photo of water nearby.",
        location: nil
    )
]

