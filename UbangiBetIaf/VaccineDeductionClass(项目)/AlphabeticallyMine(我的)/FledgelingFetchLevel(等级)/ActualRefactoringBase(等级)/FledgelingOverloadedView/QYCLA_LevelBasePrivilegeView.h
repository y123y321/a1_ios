
#import <UIKit/UIKit.h>
#import "QYCLA_LevelBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_LevelBasePrivilegeView : UIView
@property (nonatomic, weak) UIImageView *qyParm_leftImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIImageView *qyParm_rightImageView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

- (void)qyFunc_setUpView;

@end

NS_ASSUME_NONNULL_END
