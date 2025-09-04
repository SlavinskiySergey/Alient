import UIKit
import SwiftUI

public class ViewController<Content: View>: UIViewController {
  let contentController: UIHostingController<Content>
  
  public init(content: Content) {
    contentController = UIHostingController(rootView: content)
    super.init(nibName: nil, bundle: nil)
  }
  
  required init?(coder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }
  
  public override func viewDidLoad() {
    super.viewDidLoad()
    
    addChild(contentController)
    view.addSubview(contentController.view)
    setupConstraints()
  }
  
  fileprivate func setupConstraints() {
    contentController.view.translatesAutoresizingMaskIntoConstraints = false
    contentController.view.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
    contentController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
    contentController.view.leftAnchor.constraint(equalTo: view.leftAnchor).isActive = true
    contentController.view.rightAnchor.constraint(equalTo: view.rightAnchor).isActive = true
  }
}
