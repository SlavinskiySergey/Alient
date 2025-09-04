import UIKit

final class SlideTransitionAnimator: NSObject, UIViewControllerAnimatedTransitioning {
  let isReverse: Bool
  
  init(isReverse: Bool) {
    self.isReverse = isReverse
    super.init()
  }
  
  func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
    return 0.5
  }
  
  func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
    guard let fromVC = transitionContext.viewController(forKey: .from),
          let toVC = transitionContext.viewController(forKey: .to) else {
      transitionContext.completeTransition(false)
      return
    }
    
    let containerView = transitionContext.containerView
    let offScreenRight = CGAffineTransform(translationX: containerView.bounds.width, y: 0)
    let offScreenLeft = CGAffineTransform(translationX: -containerView.bounds.width, y: 0)
    
    toVC.view.transform = isReverse ? offScreenRight : offScreenLeft
    containerView.addSubview(toVC.view)
    
    UIView.animate(
      withDuration: transitionDuration(using: transitionContext),
      animations: {
        fromVC.view.transform = self.isReverse ? offScreenLeft : offScreenRight
        toVC.view.transform = .identity
      }) { finished in
        fromVC.view.transform = .identity
        let success = !transitionContext.transitionWasCancelled
        transitionContext.completeTransition(success)
      }
  }
}
