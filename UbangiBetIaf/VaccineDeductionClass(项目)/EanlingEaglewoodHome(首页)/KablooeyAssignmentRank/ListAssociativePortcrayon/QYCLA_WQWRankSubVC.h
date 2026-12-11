
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"


NS_ASSUME_NONNULL_BEGIN

@class XZHeatRoomInfo,QYCLA_RoomRankModel,WQWRoomPKRankModel;
@interface WQWRankSubHeadView :UIView
@property(nonatomic, weak) SDAnimatedImageView *qyParm_inpkImg;
@property(nonatomic, weak) UIImageView *qyParm_bgImg;
@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UILabel *qyParm_userLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;
@property(nonatomic, weak) UIButton *qyParm_liveBtn;
-(void)setData:(QYCLA_RoomRankModel *)model;
-(void)setData2:(XZHeatRoomInfo *)model;
- (void)setData3:(WQWRoomPKRankModel *)model;
@property(nonatomic, strong) QYCLA_RoomRankModel *model;
@end


@interface QYCLA_WQWRankSubVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) BOOL qyParm_isLive;
@property(nonatomic, assign) NSInteger qyParm_index;

@property(nonatomic, assign) BOOL qyParm_isLast;


@property(nonatomic, copy) NSString *ruleUrl;
@end

NS_ASSUME_NONNULL_END
