
#define YZE_CELL_HEIGHT  kScaleWidth(80)
#define YZE_CELL_WIDTH   kWidth

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PrivateChatListBaseModel;
@interface QYCLA_PrivateChatListBaseLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_avatarLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLayout;
@property (nonatomic, strong, readonly) YYTextLayout *qyParm_nicknameTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_unreadLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_timeLayout;
@property (nonatomic, strong) UIColor *nicknameNormalColor;
@property (nonatomic, copy, readonly) NSString *qyParm_unread;
@property (nonatomic, copy, readonly) NSString *nickname;
@property (nonatomic, copy, readonly) NSString *content;

@property (nonatomic, strong) QYCLA_PrivateChatListBaseModel *qyParm_baseModel;

- (void)qyFunc_layoutWithModel:(QYCLA_PrivateChatListBaseModel *)model;

@end

NS_ASSUME_NONNULL_END
