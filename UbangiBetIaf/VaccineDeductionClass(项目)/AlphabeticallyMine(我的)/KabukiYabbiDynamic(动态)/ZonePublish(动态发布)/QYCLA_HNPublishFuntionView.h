
#import <UIKit/UIKit.h>
#import "QYCLA_FaceView.h"
#import "QYCLA_MenuView.h"

#define  FUNCTIONVIEW_HEIGHT  kScaleWidth(56)

typedef NS_ENUM(NSInteger, HNPublishFuntionType) {
    
    HNPublishFuntionPhoto,
    
    HNPublishFuntionVideo,
    
    HNPublishFuntionEmoji,
    
    HNPublishFuntionMood

};

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_HNPublishFuntionView;
@protocol HNPublishFuntionViewDelegate <NSObject>

- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didClickButtonWithType:(HNPublishFuntionType)buttonType;


- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didChangeHeight:(CGFloat)height;
- (void)qyFunc_functionView:(QYCLA_HNPublishFuntionView *)qyParm_functionView didSelectFace:(NSString *)qyParm_face;

@end

@interface QYCLA_HNPublishFuntionView : UIView

@property (nonatomic, copy) void(^qyParm_callback)();

@property (nonatomic, strong) QYCLA_FaceView *qyParm_faceView;
@property (nonatomic, strong) QYCLA_MenuView *qyParm_menuView;
@property (nonatomic, weak) id<HNPublishFuntionViewDelegate> delegate;

- (void)qyFunc_hideFace;

@end

NS_ASSUME_NONNULL_END
