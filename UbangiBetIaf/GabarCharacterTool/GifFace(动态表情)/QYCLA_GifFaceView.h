
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_VoiceRoomBaseModel;
@interface QYCLA_GifFaceView : UIView

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *baseModel;

- (void)qyFunc_setUpView;


- (void)qyFunc_showView;

@end

NS_ASSUME_NONNULL_END
