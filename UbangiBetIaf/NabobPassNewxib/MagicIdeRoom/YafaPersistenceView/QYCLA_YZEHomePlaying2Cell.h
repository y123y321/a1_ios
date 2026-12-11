
#import <UIKit/UIKit.h>


@class QYCLA_HomePlayingModel;

@protocol YZEHomePlayingCellDelegate2 <NSObject>
- (void)cellClickPushVC2:(QYCLA_HomePlayingModel *)model user_id:(NSString *)user_id;
- (void)cellRightClickPushVC2:(QYCLA_HomePlayingModel *)model;
@end

NS_ASSUME_NONNULL_BEGIN
static NSString * const resid2 = @"QYCLA_YZEHomePlaying2Cell";

@interface QYCLA_YZEHomePlaying2Cell : UITableViewCell
@property (weak, nonatomic) IBOutlet UIButton *qyParm_rightBtn;

@property (nonatomic, weak) id<YZEHomePlayingCellDelegate2> cellDelegate;
- (void)setModel:(QYCLA_HomePlayingModel *)model;
@property (nonatomic, assign) BOOL showPalying;
@property (nonatomic, assign) BOOL qyParm_isOnline;

@end

NS_ASSUME_NONNULL_END
