
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_VoiceRoomCardView;
@protocol YZEVoiceRoomCardViewDelegate <NSObject>


@end

@interface QYCLA_VoiceRoomCardView : UIView

@property (nonatomic, weak) id<YZEVoiceRoomCardViewDelegate> delegate;

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel data:(NSDictionary *)data;


@end

NS_ASSUME_NONNULL_END
