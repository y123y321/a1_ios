
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, YZEBaseEmptyStatusControllerType) {
    
    YZEBaseEmptyStatusControllerTypeRequestFailure,
    
    YZEBaseEmptyStatusControllerTypeNull,
    
    YZEBaseEmptyStatusControllerTypeNoPhoto,
    
    YZEBaseEmptyStatusControllerTypeGrayImage,
    
    YZEBaseEmptyStatusControllerTypeNumber,
    
    YZEBaseEmptyStatusControllerTypeOrderNull,
    
    YZEBaseEmptyStatusControllerTypeConfessionNull,
    
    YZEBaseEmptyStatusControllerCommentsConfessionNull,
    
    YZEBaseEmptyStatusControllerCommentsDynmicNull,

    YZEBaseEmptyStatusControllerChatListNull,
    
    YZEBaseEmptyStatusControllerChatListMsrNull,

};


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_DefaultPageController : UIViewController

@property (nonatomic, strong) UIScrollView *qyParm_associatedScollView;
@property (nonatomic, strong) UIView *qyParm_defaultView;

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type qyParm_clickHandler:(void (^)(void))qyParm_clickHandler;

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type qyParm_startY:(CGFloat)qyParm_startY qyParm_clickHandler:(void (^)(void))qyParm_clickHandler;
- (void)qyFunc_hideEmptyStatusWithHideHandler:(void (^)(void))qyParm_hideHandler;
- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type display:(BOOL)display networkStatus:(BOOL)networkStatus qyParm_clickHandler:(void (^)(void))qyParm_clickHandler qyParm_hideHandler:(void (^)(void))qyParm_hideHandler;

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type display:(BOOL)display qyParm_startY:(CGFloat)qyParm_startY networkStatus:(BOOL)networkStatus qyParm_clickHandler:(void (^)(void))qyParm_clickHandler qyParm_hideHandler:(void (^)(void))qyParm_hideHandler;

@end

NS_ASSUME_NONNULL_END
