
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZLevelLabelView : UIView

@property(nonatomic, copy) NSString *qyParm_user_agent_category;

@property (strong,  nonatomic) YYLabel *qyParm_contentLabel;

@property (strong,  nonatomic) UITextView *textViewLabel;


- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili;
- (void)setLevle:(NSString *)levle KnighthoodUrl:(NSString *)knighthoodurl;

- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(nonnull NSString *)knighthoodurl qyParm_userNum:(NSString *)qyParm_userNum role:(NSString *)role medal:(NSString *)meidal qyParm_isNew:(NSString *)qyParm_isNew;
- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(nonnull NSString *)knighthoodurl qyParm_userNum:(NSString *)qyParm_userNum role:(NSString *)role medal:(NSString *)meidal qyParm_isNew:(NSString *)qyParm_isNew titleUrl:(NSString *)titleUrl;

- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(NSString *)knighthoodurl;

- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(NSString *)knighthoodurl titleUrl:(NSString *)titleUrl;

- (void)setGuildShow:(NSString *)name withImg:(NSString *)url;
@end

NS_ASSUME_NONNULL_END
