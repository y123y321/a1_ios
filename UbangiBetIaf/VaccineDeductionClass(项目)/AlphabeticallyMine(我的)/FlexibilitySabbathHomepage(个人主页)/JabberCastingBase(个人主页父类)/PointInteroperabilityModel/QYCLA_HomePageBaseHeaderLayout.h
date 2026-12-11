
#import <Foundation/Foundation.h>
#import "QYCLA_HomePageBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomePageBaseHeaderLayout : NSObject
@property (nonatomic, assign, readonly) CGRect qyParm_cycleLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_containerLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_cardLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_onlineLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_arrowLayout;
@property (nonatomic, assign, readonly) CGRect numberIconLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_idLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_tipsLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_followLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_fansLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_textSignatureLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_enterRoomLayout;
@property (nonatomic, assign, readonly) CGFloat viewHeight;


@property (nonatomic, copy, readonly) NSString *nickname;
@property (nonatomic, strong, readonly) UIColor *qyParm_bigColor;
@property (nonatomic, strong, readonly) UIColor *qyParm_smallColor;
@property (nonatomic, copy, readonly) NSString *qyParm_online;
@property (nonatomic, copy, readonly) NSString *qyParm_idString;
@property (nonatomic, copy, readonly) NSString *qyParm_sex;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_follow;
@property (nonatomic, copy, readonly) NSString *qyParm_fans;
@property (nonatomic, copy, readonly) NSString *qyParm_textSignature;



@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;

- (void)qyFunc_layoutWithModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel;

@end

NS_ASSUME_NONNULL_END
