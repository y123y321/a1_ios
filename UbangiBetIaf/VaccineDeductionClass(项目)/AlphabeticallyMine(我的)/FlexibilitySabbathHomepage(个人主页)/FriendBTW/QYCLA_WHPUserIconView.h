
#import <UIKit/UIKit.h>
#import "QYCLA_WHPBtwMgrModel.h"

NS_ASSUME_NONNULL_BEGIN



@interface QYCLA_WHPUserIconView : UIView

@property (nonatomic, weak) UIImageView *qyParm_decorationImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;

@property(nonatomic, weak) UILabel *qyParm_levelLab;

@property(nonatomic, copy) NSString *user_id;


- (void)qyFunc_setUrl:(NSString *)url withTitle:(NSString *)title;
- (void)qyFunc_setUrl:(NSString *)url withSTitle:(NSString *)title;

@end

NS_ASSUME_NONNULL_END
