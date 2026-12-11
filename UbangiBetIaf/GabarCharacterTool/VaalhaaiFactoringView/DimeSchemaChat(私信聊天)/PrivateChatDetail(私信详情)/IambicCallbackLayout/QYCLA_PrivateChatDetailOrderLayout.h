#define PLAY_DETAIL @"PLAY_DETAIL"
#define PLAY_BALANCE @"PLAY_BALANCE"

#import "QYCLA_PrivateChatDetailBaseLayout.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatDetailOrderLayout : QYCLA_PrivateChatDetailBaseLayout


@property (nonatomic, assign, readonly) CGRect qyParm_containerViewLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;


@property (nonatomic, assign, readonly) CGRect qyParm_contentLeftBtnLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentRightBtnLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_contentBottomBtnLayout;

@property (nonatomic, copy) NSString *bottomBtnText;
@property (nonatomic, copy) UIColor *bottomBackColor;

@property (nonatomic, assign) BOOL qyParm_isTechnician;

@end

NS_ASSUME_NONNULL_END









