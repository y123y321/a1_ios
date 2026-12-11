
#import <UIKit/UIKit.h>
#import "QYCLA_VoiceRoomBaseModel.h"
NS_ASSUME_NONNULL_BEGIN


@class QYCLA_VoiceRoomBaseController;
@interface QYCLA_VoiceRoomMoreView : UIView

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;

@property (nonatomic, copy) void (^qyParm_popHandler)(void);


- (instancetype)initWithFrame3:(CGRect)frame qyParm_baseModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel;


@end

NS_ASSUME_NONNULL_END
