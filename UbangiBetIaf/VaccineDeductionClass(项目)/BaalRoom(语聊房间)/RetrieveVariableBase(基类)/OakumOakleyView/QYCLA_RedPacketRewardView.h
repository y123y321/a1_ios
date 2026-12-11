
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZERedPacketRewardModel : NSObject
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, assign) BOOL qyParm_haveNothing;
@end

@interface QYCLA_RedPacketRewardView : UIView

- (instancetype)initWithFrame:(CGRect)frame qyParm_rewardModel:(YZERedPacketRewardModel *)qyParm_rewardModel;

@end

NS_ASSUME_NONNULL_END
