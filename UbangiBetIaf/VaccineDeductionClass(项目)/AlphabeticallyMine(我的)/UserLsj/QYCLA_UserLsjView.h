
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserLsjView : UIView

- (instancetype)initWithSex:(BOOL)isMale;

@property(nonatomic, copy) NSString *content;

@property(nonatomic, copy) void (^clickEnterRoom)(void);


- (void)setUserInfo:(NSString *)text1 :(NSString *)text2;
- (void)ksetImgUrl:(NSString *)url;

- (void)ksetVoiceUrl:(NSString *)url;

@end

NS_ASSUME_NONNULL_END
