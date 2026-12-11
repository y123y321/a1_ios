
import UIKit

@objc
class RoomModalTransitionManager: NSObject, UIViewControllerAnimatedTransitioning, UIViewControllerTransitioningDelegate {
    
    @objc public var transitionDuration = 0.35
    @objc public var backgroundAlpha = 0.65
    @objc public var containerHeightRatio = 1.0
    
    private var isPresenting = true
    
    lazy var dimmingView = {
        let v = UIView()
        v.isUserInteractionEnabled = true
        let tap = UITapGestureRecognizer(target: self, action: #selector(dimmingViewTapped))
        v.addGestureRecognizer(tap)
        return v;
    }()
    weak var presentedViewController: UIViewController?
    weak var presentingViewController: UIViewController?
    
    // 动画时间
    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return transitionDuration // 系统默认模态动画时间
    }

    // 动画实现
    func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
        guard let toView = transitionContext.viewController(forKey: .to)?.view,
              let fromView = transitionContext.viewController(forKey: .from)?.view else {
            return
        }

        let containerView = transitionContext.containerView
        let duration = transitionDuration(using: transitionContext)
        
        if isPresenting {
            dimmingView.backgroundColor = UIColor.black.withAlphaComponent(0)
            containerView.addSubview(dimmingView)
            dimmingView.frame = containerView.bounds;

            toView.frame = CGRect(x: 0, y: containerView.bounds.height, width: containerView.bounds.width, height: containerView.bounds.height * containerHeightRatio)
            containerView.addSubview(toView)

            UIView.animate(withDuration: duration, animations: {
                self.dimmingView.backgroundColor = UIColor.black.withAlphaComponent(self.backgroundAlpha)
                toView.frame = CGRect(x: 0, y: containerView.bounds.height * (1 - self.containerHeightRatio),
                                      width: containerView.bounds.width, height: containerView.bounds.height * self.containerHeightRatio)
            }, completion: { _ in
                transitionContext.completeTransition(true)
            })
        } else {
            UIView.animate(withDuration: duration, animations: {
                self.dimmingView.backgroundColor = UIColor.black.withAlphaComponent(0)
                fromView.frame = CGRect(x: 0, y: containerView.bounds.height,
                                        width: containerView.bounds.width, height: containerView.bounds.height * self.containerHeightRatio)
            }, completion: { _ in
                self.dimmingView.removeFromSuperview()
                fromView.removeFromSuperview()
                transitionContext.completeTransition(true)
            })
        }
    }

    func animationController(forPresented presented: UIViewController, presenting: UIViewController, source: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        isPresenting = true
        presentedViewController = presented
        presentingViewController = presenting
        return self
    }

    func animationController(forDismissed dismissed: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        isPresenting = false
        return self
    }
    
    @objc private func dimmingViewTapped() {
        presentedViewController?.dismiss(animated: true)
    }
}

