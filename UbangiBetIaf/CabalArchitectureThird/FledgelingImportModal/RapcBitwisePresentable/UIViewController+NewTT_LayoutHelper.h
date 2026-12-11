
#import <UIKit/UIKit.h>
@class QYCLA_HWPanModalPresentationController;

NS_ASSUME_NONNULL_BEGIN

@protocol HWPanModalPresentableLayoutProtocol <NSObject>

@property (nonatomic, assign, readonly) CGFloat qyParm_topLayoutOffset;

@property (nonatomic, assign, readonly) CGFloat bottomLayoutOffset;

@property (nonatomic, assign, readonly) CGFloat qyParm_shortFormYPos;

@property (nonatomic, assign, readonly) CGFloat qyParm_longFormYPos;

@property (nonatomic, assign, readonly) CGFloat bottomYPos;

@end




@interface UIViewController (LayoutHelper) <HWPanModalPresentableLayoutProtocol>

@property (nullable, nonatomic, strong, readonly) QYCLA_HWPanModalPresentationController *qyParm_hw_presentedVC;

@end

NS_ASSUME_NONNULL_END
