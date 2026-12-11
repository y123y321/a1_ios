
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZMusicRoomPushView : UIView

- (void)setViewData2:(NSDictionary *)data;

- (void)setViewData:(NSDictionary *)data;

@property (nonatomic, assign) BOOL qyParm_canShow;

@property (nonatomic, copy) NSString *qyParm_teamId;
@property (nonatomic, assign) BOOL qyParm_isGame;

@end

NS_ASSUME_NONNULL_END

