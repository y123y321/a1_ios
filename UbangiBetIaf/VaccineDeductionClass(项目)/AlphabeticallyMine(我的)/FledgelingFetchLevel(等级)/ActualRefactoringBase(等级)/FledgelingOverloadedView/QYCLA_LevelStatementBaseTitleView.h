
#define TITLE_VIEW_TITLE_HEIGHT kScaleWidth(43)

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LevelStatementBaseTitleView : UIView

@property (nonatomic, weak) CALayer *line;
@property (nonatomic, weak) UILabel *enTitleLabel;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UIImageView *detailImageBg;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
