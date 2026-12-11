
#define BUTTON_MARGIN kScaleWidth(15)
#define BUTTON_CENTERMARGIN 2
#define FUNCTION_BUTTON_WIDTH_AND_HEIGHT kScaleWidth(36)
#define BIG_FUNCTION_BUTTON_WIDTH_AND_HEIGHT kScaleWidth(36)



#import "XZEnumHeader.h"
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRoomFunctionView;

@protocol YZEVoiceRoomFunctionViewDelegate <NSObject>

- (void)qyFunc_functionView:(QYCLA_VoiceRoomFunctionView *)qyParm_functionView didTouchButtonWithType:(YZEVoiceRoomFunctionViewButtonType)type button:(UIButton *)button;

@end

@interface QYCLA_VoiceRoomFunctionView : UIView
@property (nonatomic, weak) UIButton *setMuteButton;
@property (nonatomic, weak) UIButton *qyParm_remoteVoiceButton;
@property (nonatomic, weak) UIButton *qyParm_faceButton;

@property (nonatomic, weak) UIButton *qyParm_giftButton;
@property (nonatomic, weak) id<YZEVoiceRoomFunctionViewDelegate> delegate;

+ (instancetype)qyParm_functionView;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

- (void)qyFunc_updateQueueCount:(NSString *)count;

- (void)qyFunc_updateQueueBossCount:(NSDictionary *)count;

- (void)refreshTopicBtnHidden ;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
