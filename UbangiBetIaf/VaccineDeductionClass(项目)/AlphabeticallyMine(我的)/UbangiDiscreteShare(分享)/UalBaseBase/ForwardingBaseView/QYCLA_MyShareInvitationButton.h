
#import <UIKit/UIKit.h>
#import "QYCLA_ArrowView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyShareInvitationButton : UIButton

@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_countLabel;
@property (nonatomic, weak) QYCLA_ArrowView *qyParm_arrowView;


- (void)qyFunc_setDataWithCount:(NSString *)count unit:(NSString *)unit;

@end

NS_ASSUME_NONNULL_END
