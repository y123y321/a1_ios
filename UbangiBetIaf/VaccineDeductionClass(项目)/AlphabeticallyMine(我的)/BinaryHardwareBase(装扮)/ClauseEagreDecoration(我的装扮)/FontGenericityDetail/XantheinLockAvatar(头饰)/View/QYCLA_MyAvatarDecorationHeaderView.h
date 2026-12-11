
#import "QYCLA_MyDecorationHeaderView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyAvatarDecorationHeaderView : QYCLA_MyDecorationHeaderView
@property (nonatomic, assign) BOOL showSound;

@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, copy) void (^qyParm_updateAvatarHandler)(void);

- (void)qyFunc_setTitle:(NSString *)title ;
@end

NS_ASSUME_NONNULL_END
