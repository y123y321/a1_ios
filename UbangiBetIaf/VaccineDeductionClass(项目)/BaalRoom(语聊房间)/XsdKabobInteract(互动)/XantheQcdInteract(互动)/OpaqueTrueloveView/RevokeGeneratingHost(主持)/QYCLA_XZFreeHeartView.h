
#import <UIKit/UIKit.h>

@class XZHeatRoomInfo;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZFreeHeartView : UIView

@property (copy, nonatomic) NSString *time;

@property (copy, nonatomic) NSString *roomId;


- (instancetype)init2;
@end



@interface XZRankPopView : UIView

+ (instancetype)xzshare ;
@property (strong, nonatomic) XZHeatRoomInfo *info;

@end

NS_ASSUME_NONNULL_END
