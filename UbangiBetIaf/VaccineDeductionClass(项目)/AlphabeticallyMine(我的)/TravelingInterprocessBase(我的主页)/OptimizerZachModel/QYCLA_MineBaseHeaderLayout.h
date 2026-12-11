
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MineBaseHeaderLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_statusLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_onlineLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_editLayout;
@property (nonatomic, assign, readonly) CGRect numberIconLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_idLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_functionViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_followLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_fansLayout;
@property (nonatomic, assign, readonly) CGRect centerLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_dynamicLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_coinLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_earnLayout;



@property (nonatomic, copy, readonly) NSString *nickname;
@property (nonatomic, strong, readonly) UIColor *qyParm_bigColor;
@property (nonatomic, strong, readonly) UIColor *qyParm_smallColor;
@property (nonatomic, copy, readonly) NSString *qyParm_online;
@property (nonatomic, copy, readonly) NSString *qyParm_idString;
@property (nonatomic, copy, readonly) NSString *qyParm_age;
@property (nonatomic, copy, readonly) NSString *qyParm_sex;
@property (nonatomic, strong, readonly) UIColor *qyParm_sexAndAgeColor;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_follow;
@property (nonatomic, copy, readonly) NSString *qyParm_fans;
@property (nonatomic, copy, readonly) NSString *qyParm_dynamic;

@property (nonatomic, strong) QYCLA_UserModel *qyParm_userModel;

- (void)qyFunc_layoutWithModel:(QYCLA_UserModel *)qyParm_userModel;

@end

NS_ASSUME_NONNULL_END
