
#import <UIKit/UIKit.h>

typedef void (^JPEdgeLeftPanBegan)(UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR);
typedef void (^JPEdgeLeftPanChanged)(CGFloat persent, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR);
typedef void (^JPEdgeLeftPanWillEnded)(BOOL isToFinish, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR);
typedef void (^JPEdgeLeftPanEnded)(BOOL isFinish, UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR);




@interface QYCLA_JPPopInteraction : UIPercentDrivenInteractiveTransition
@property (nonatomic, assign) BOOL qyParm_interaction;
@property (nonatomic, strong) UIScreenEdgePanGestureRecognizer *qyParm_edgeLeftPanGR;
@property (nonatomic, copy) JPEdgeLeftPanBegan qyParm_panBegan;
@property (nonatomic, copy) JPEdgeLeftPanChanged qyParm_panChanged;
@property (nonatomic, copy) JPEdgeLeftPanWillEnded qyParm_panWillEnded;
@property (nonatomic, copy) JPEdgeLeftPanEnded qyParm_panEnded;
@end
