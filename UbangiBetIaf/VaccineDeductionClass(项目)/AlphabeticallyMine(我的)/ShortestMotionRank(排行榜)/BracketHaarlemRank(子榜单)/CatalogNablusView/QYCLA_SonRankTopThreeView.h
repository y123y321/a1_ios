
#import <UIKit/UIKit.h>
#import "QYCLA_SonRankTopThreeLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SonRankTopThreeView : UIView

@property (nonatomic, weak) UIImageView *qyParm_topAvatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_numImageView;

@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_rankImageView;
@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;
@property (nonatomic, weak) UIImageView *qyParm_typeImageView;
@property (nonatomic, weak) UILabel *qyParm_rankLabel;
@property (nonatomic, strong) QYCLA_SonRankTopThreeLayout *layout;

- (void)qyFunc_setUpView;

- (void)qyFunc_setViewDataWithLayout:(QYCLA_SonRankTopThreeLayout *)layout;

@end

NS_ASSUME_NONNULL_END
