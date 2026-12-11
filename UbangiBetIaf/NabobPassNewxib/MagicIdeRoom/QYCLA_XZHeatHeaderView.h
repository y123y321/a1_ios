
#import <UIKit/UIKit.h>
#import "QYCLA_HeatRankModel.h"
#import "QYCLA_YCMenuView.h"
@class QYCLA_PublicLabel;
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZHeatHeaderView : UIView

lgf_XibViewForH;

@property (weak, nonatomic) IBOutlet QYCLA_PublicLabel *qyParm_pmLabel;

@property (strong, nonatomic) QYCLA_HeatRankModel *model;
- (void)setModel2:(QYCLA_HeatRankModel *)model ;

@property (copy, nonatomic) void(^qyParm_timeSeleted)(NSInteger index);

@property (copy, nonatomic) void(^qyParm_disAction)(void);

@property (copy, nonatomic) void(^scrollSelf)(void);

@property (strong, nonatomic) QYCLA_YCMenuView *qyParm_menuView;

@end

NS_ASSUME_NONNULL_END
