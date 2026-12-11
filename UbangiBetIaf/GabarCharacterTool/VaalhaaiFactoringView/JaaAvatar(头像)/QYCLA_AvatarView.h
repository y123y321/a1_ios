
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_AvatarView : UIView

@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;

- (void)qyFunc_setViewDataWithAvatarUrl:(NSString *)qyParm_avatarUrl decorationUrl:(NSString *)decorationUrl;


- (void)qyFunc_setViewDataWithAvatarUrl:(NSString *)qyParm_avatarUrl decorationUrl:(NSString *)decorationUrl WithSvgaUrl:(NSString *)svgaurl;
@end

NS_ASSUME_NONNULL_END
