//
//  ViewController.swift
//  CoursesApp
//
//  Created by Aysel Heydarova on 14.07.26.
//

import UIKit
import SnapKit

class CoursesViewController: UIViewController {
    
    private let courses: [Course] = [
        Course(title: "Swift Basics", description: "Variables, conditions and loops", iconName: "swift"),
        Course(title: "UIKit", description: "Creating user interfaces", iconName: "iphone"),
        Course(title: "Networking", description: "Working with APIs", iconName: "network"),
        Course(title: "Architecture", description: "MVC and MVVM", iconName: "building.columns"),
        Course(title: "Git", description: "Version control basics", iconName: "arrow.triangle.branch")
    ]
    
    private let tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.rowHeight = 80
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(CourseTableViewCell.self, forCellReuseIdentifier: CourseTableViewCell.identifier)
        addSubviews()
        addConstraints()
    }
    
    private func addSubviews() {
        view.addSubview(tableView)
    }
    
    private func addConstraints() {
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
}

extension CoursesViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        courses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "BasicCourseCell")
//        let course = courses[indexPath.row]
//        
//        cell.textLabel?.text = course.title
//        cell.detailTextLabel?.text = course.description
//        cell.imageView?.image = UIImage(systemName: course.iconName)
//        
//        return cell
        
        let cell = tableView.dequeueReusableCell(withIdentifier: CourseTableViewCell.identifier, for: indexPath) as? CourseTableViewCell
        
        guard let cell else { return UITableViewCell() }
        let course = courses[indexPath.row]
        cell.configure(with: course)
        return cell
    }
}

extension CoursesViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let selectedCourse = courses[indexPath.row]
        
        let detailViewController = CourseDetailViewController(courseTitle: selectedCourse.title)
        
        navigationController?.pushViewController(detailViewController, animated: true)
        
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
