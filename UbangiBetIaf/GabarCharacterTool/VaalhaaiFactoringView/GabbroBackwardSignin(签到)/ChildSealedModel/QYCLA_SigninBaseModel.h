



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class YZESigninConfigBaseModel;
@interface QYCLA_SigninBaseModel : NSObject
@property (nonatomic, copy) NSString *user_signin_serial_total;
@property (nonatomic, copy) NSString *today_is_signin;
@property (nonatomic, copy) NSString *today_coin;
@property (nonatomic, copy) NSString *today_exp;
@property (nonatomic, strong) NSArray <YZESigninConfigBaseModel *>*signin_config;
@end
 
@interface YZESigninConfigBaseModel  : NSObject

@property (nonatomic, copy) NSString *user_signin_serial_total;
@property (nonatomic, copy) NSString *user_signin_score;
@property (nonatomic, copy) NSString *user_signin_special_flg;

@end

NS_ASSUME_NONNULL_END
