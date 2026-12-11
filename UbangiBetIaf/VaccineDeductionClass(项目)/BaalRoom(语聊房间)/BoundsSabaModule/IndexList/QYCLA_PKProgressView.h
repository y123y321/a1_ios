
#import <UIKit/UIKit.h>
#import "XZEnumHeader.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PKProgressView : UIView

@property (assign, nonatomic) float qyParm_leftValue;
@property (assign, nonatomic) float qyParm_rightValue;

- (void)updatePKRoomType:(XZPKRoomType)qyParm_roomType value:(float)value;

- (void)hidde;

- (void)changeLoseByRoomType:(XZPKRoomType)roomtype;

@property(nonatomic, assign) BOOL islive;
@end

NS_ASSUME_NONNULL_END
