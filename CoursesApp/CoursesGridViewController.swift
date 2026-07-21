//
//  CoursesGridViewController.swift
//  CoursesApp
//
//  Created by Lala Suleymanova on 17.07.26.
//

import UIKit
import SnapKit

class CoursesGridViewController: UIViewController {
    
    private let courses: [Course] = [
        Course(title: "Swift Basics", description: "Variables, conditions and loops", iconName: "swift"),
        Course(title: "UIKit", description: "Creating user interfaces", iconName: "iphone"),
        Course(title: "Networking", description: "Working with APIs", iconName: "network"),
        Course(title: "Architecture", description: "MVC and MVVM", iconName: "building.columns"),
        Course(title: "Git", description: "Version control basics", iconName: "arrow.triangle.branch")
    ]
    
    private let collectionView : UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        
        layout.scrollDirection = .vertical
        layout.sectionInset = UIEdgeInsets(
            top: 16,
            left: 16,
            bottom: 16,
            right: 16
        )
        
        layout.minimumInteritemSpacing = 12
        layout.minimumLineSpacing = 12
        
        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        collection.backgroundColor = .systemBackground
        
        return collection
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    private func setupUI(){
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(CourseCollectionViewCell.self, forCellWithReuseIdentifier: CourseCollectionViewCell.identifier)
        addSubviews()
        addConstraints()
    }
    
    private func addSubviews(){
        view.addSubview(collectionView)
    }
    
    private func addConstraints(){
        collectionView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
}

// MARK: - Data Source
extension CoursesGridViewController : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        courses.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CourseCollectionViewCell.identifier, for: indexPath) as? CourseCollectionViewCell
        
        guard let cell else { return UICollectionViewCell() }
        
        let course = courses[indexPath.item]
        cell.configure(with: course)
        
        return cell
    }
}


extension CoursesGridViewController: UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {

        let selectedCourse = courses[indexPath.item]

        let detailViewController = CourseDetailViewController(courseTitle: selectedCourse.title)

        navigationController?.pushViewController(detailViewController, animated: true)
    }
}

extension CoursesGridViewController : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let horizontalInsets : CGFloat = 32
        let interItemSpacing : CGFloat = 24
        let availableWidth = collectionView.bounds.width - horizontalInsets - interItemSpacing
        
        let cellWidth = availableWidth / 3
        
        return CGSize(width: cellWidth, height: 160)
    }
}
