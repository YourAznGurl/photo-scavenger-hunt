//
//  FullImageViewController.swift
//  ScavengerHunt
//
//  Created by Ena  on 9/7/26.
//

import UIKit

class FullImageViewController: UIViewController {

    var image: UIImage?

    @IBOutlet weak var imageView: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
        imageView.image = image
    }
}
