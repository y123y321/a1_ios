
#import <UIKit/UIKit.h>

@class QYCLA_HomePlayingModel;

@protocol YZEHomePlayingCellDelegate <NSObject>
- (void)cellClickPushVC:(QYCLA_HomePlayingModel *)model user_id:(NSString *)user_id;
- (void)cellRightClickPushVC:(QYCLA_HomePlayingModel *)model;
@end

NS_ASSUME_NONNULL_BEGIN
static NSString * const resid1 = @"QYCLA_YZEHomePlayingCell";

@interface QYCLA_YZEHomePlayingCell : UITableViewCell
@property (weak, nonatomic) IBOutlet UIButton *qyParm_rightBtn;

@property (nonatomic, weak) id<YZEHomePlayingCellDelegate> cellDelegate;
- (void)setModel:(QYCLA_HomePlayingModel *)model; 
@property (nonatomic, assign) BOOL showPalying;
@property (nonatomic, assign) BOOL qyParm_isOnline;

@end

NS_ASSUME_NONNULL_END
