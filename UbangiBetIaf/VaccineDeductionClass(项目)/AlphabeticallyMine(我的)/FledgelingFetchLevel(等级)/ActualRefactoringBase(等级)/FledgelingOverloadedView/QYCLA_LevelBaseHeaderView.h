
#import <UIKit/UIKit.h>
#import "QYCLA_LevelBaseModel.h"
#import "QYCLA_LineProgressView.h"

NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_LevelBaseHeaderView : UIView

@property (nonatomic, weak) UIImageView *qyParm_currentLevelImageView;
@property (nonatomic, weak) UIImageView *qyParm_nextLevelImageView;
@property (nonatomic, weak) QYCLA_LineProgressView *progressView;
@property (nonatomic, weak) UILabel *qyParm_levelTipsLabel;


- (void)qyFunc_setUpView;

- (void)qyFunc_setViewDataWithModel:(QYCLA_LevelBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
