#define AVATAR_WIDTH_HEIGHT kScaleWidth(40)
#define REPLY_AVATAR_WIDTH_HEIGHT kScaleWidth(32)
#import <Foundation/Foundation.h>
#import "HNMyZoneCommentModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNMyZoneCommentLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_timeLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_contentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_contentTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyTimeLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyAvatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyNicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_replyTextLayout;

@property (nonatomic, assign, readonly) CGFloat cellHeight;

@property (nonatomic, copy, readonly) NSString *qyParm_nicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_ageString;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_contentString;

@property (nonatomic, copy, readonly) NSString *qyParm_replyNicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_replyString;

@property (nonatomic, strong) HNMyZoneCommentModel *qyParm_commentModel;

- (void)qyFunc_layoutWithModel:(HNMyZoneCommentModel *)qyParm_commentModel;


@end

NS_ASSUME_NONNULL_END

 








