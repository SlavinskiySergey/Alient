import CameraFeature
import ComposableArchitecture
import QRCodeFeature
import Resources
import SwiftUI
import UIKit
import Utility

final public class MainFlowViewController: UITabBarController {
  let store: StoreOf<MainFlowReducer>
  
  private let tabBarView = UIView()
  private var buttons: [UIButton] = []
  private let tabBarBackgroundView = UIView()
  private var centerConstraint: NSLayoutConstraint?
  
  public init(store: StoreOf<MainFlowReducer>) {
    self.store = store
    super.init(nibName: nil, bundle: nil)
  }

  required init?(coder aDecoder: NSCoder) {
    fatalError("init(coder:) has not been implemented")
  }
  
  public override func viewDidLoad() {
    super.viewDidLoad()
    
    delegate = self
    setView()
  }
  
  private func setView() {
    generateControllers()

    view.addSubview(tabBarView)
    let tabBarHeight = 56.0
    tabBarView.backgroundColor = UIColor(Colors.bgPrimary.swiftUIColor.opacity(0.54))
    tabBarView.translatesAutoresizingMaskIntoConstraints = false
    tabBarView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60).isActive = true
    tabBarView.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -180).isActive = true
    tabBarView.heightAnchor.constraint(equalToConstant: tabBarHeight).isActive = true
    tabBarView.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    tabBarView.layer.cornerRadius = tabBarHeight / 2.0
        
    let padding = 4.0
    let tabBarBackgroundHeight = tabBarHeight - padding
    tabBarView.addSubview(tabBarBackgroundView)
    tabBarBackgroundView.translatesAutoresizingMaskIntoConstraints = false
    tabBarBackgroundView.widthAnchor.constraint(equalTo: tabBarView.widthAnchor, multiplier: 1/CGFloat(buttons.count), constant: -padding).isActive = true
    tabBarBackgroundView.heightAnchor.constraint(equalTo: tabBarView.heightAnchor, constant: -padding).isActive = true
    tabBarBackgroundView.centerYAnchor.constraint(equalTo: tabBarView.centerYAnchor).isActive = true
    tabBarBackgroundView.layer.cornerRadius = tabBarBackgroundHeight / 2.0
    tabBarBackgroundView.backgroundColor = Colors.dsGrey16.color
        
    for x in 0..<buttons.count {
      view.addSubview(buttons[x])
      buttons[x].tag = x
      buttons[x].centerYAnchor.constraint(equalTo: tabBarView.centerYAnchor).isActive = true
      buttons[x].widthAnchor.constraint(equalTo: tabBarView.widthAnchor, multiplier: 1/CGFloat(buttons.count)).isActive = true
      buttons[x].heightAnchor.constraint(equalTo: tabBarView.heightAnchor).isActive = true
      buttons[x].addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
      if x == 0 {
        buttons[x].leftAnchor.constraint(equalTo: tabBarView.leftAnchor).isActive = true
        buttons[x].tintColor = Colors.dsGrey16.color
        centerConstraint = tabBarBackgroundView.centerXAnchor.constraint(equalTo: buttons[x].centerXAnchor)
        centerConstraint?.isActive = true
      } else {
        buttons[x].leftAnchor.constraint(equalTo: buttons[x-1].rightAnchor).isActive = true
      }
    }
  }

  private func generateControllers() {
    let camera = generateViewControllers(
      title: L10n.Main.Button.scan,
      vc: ViewController(
        content: CameraView(
          store: store.scope(
            state: \.camera,
            action: \.camera
          )
        )
      )
    )
    let qrCode = generateViewControllers(
      title: L10n.Main.Button.code,
      vc: ViewController(
        content: QRCodeView(
          store: store.scope(
            state: \.qrCode,
            action: \.qrCode
          )
        )
      )
    )
    viewControllers = [camera, qrCode]
  }

  private func generateViewControllers(title: String, vc: UIViewController) -> UIViewController {
    let button = UIButton()
    button.translatesAutoresizingMaskIntoConstraints = false
    button.tintColor = Colors.bgSecondary.color
    button.setTitle(title, for: .normal)
    button.titleLabel?.font = UIFont.systemFont(ofSize: 16)
    buttons.append(button)
    return vc
  }
  
  @objc private func buttonTapped(sender: UIButton) {
    selectedIndex = sender.tag
    
    for button in buttons {
      button.tintColor = UIColor(Colors.bgPrimary.swiftUIColor.opacity(0.54))
    }
    
    UIView.animate(withDuration: 0.5, delay: 0 , options: .beginFromCurrentState) {
      self.centerConstraint?.isActive = false
      self.centerConstraint = self.tabBarBackgroundView.centerXAnchor.constraint(equalTo: self.buttons[sender.tag].centerXAnchor)
      self.centerConstraint?.isActive = true
      self.buttons[sender.tag].tintColor = Colors.dsGrey16.color
      self.tabBarView.layoutIfNeeded()
    }
  }
}

extension MainFlowViewController: UITabBarControllerDelegate {
  public func tabBarController(
    _ tabBarController: UITabBarController,
    animationControllerForTransitionFrom
    fromVC: UIViewController,
    to toVC: UIViewController
  ) -> UIViewControllerAnimatedTransitioning? {
    let fromIndex = viewControllers?.firstIndex(of: fromVC) ?? .zero
    let toIndex = viewControllers?.firstIndex(of: toVC) ?? .zero
    return SlideTransitionAnimator(isReverse: fromIndex < toIndex)
  }
}
