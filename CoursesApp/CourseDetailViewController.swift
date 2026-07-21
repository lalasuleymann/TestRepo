//
//  CourseDetailViewController.swift
//  CoursesApp
//
//  Created by Aysel Heydarova on 14.07.26.
//

import UIKit

class CourseDetailViewController: UIViewController {
    
    init(courseTitle: String) {
        super.init(nibName: nil, bundle: nil)
        title = courseTitle
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }
}
