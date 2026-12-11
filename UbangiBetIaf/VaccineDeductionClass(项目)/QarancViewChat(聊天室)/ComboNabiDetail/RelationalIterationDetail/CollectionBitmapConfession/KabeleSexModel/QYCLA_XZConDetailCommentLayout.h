
#import <Foundation/Foundation.h>
#import "QYCLA_ConfessionCommentModel.h"

#define COMMENT_AVATAR_WIDTH_HEIGHT kScaleWidth(40)

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZConDetailCommentLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_userLevelViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_timeLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_commentLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_commentTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyButtonLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_replyTextLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_totalReplyLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_followButtonLayout;
@property (nonatomic, assign, readonly) CGFloat cellHeight;

@property (nonatomic, strong, readonly) NSURL *qyParm_avatarUrl;
@property (nonatomic, copy, readonly) NSString *qyParm_nicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_ageString;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_commentString;
@property (nonatomic, copy, readonly) NSString *qyParm_replyString;
@property (nonatomic, copy, readonly) NSString *qyParm_totalReplyString;

@property (nonatomic, copy, readonly) NSString *qyParm_user_nobility_source;

@property (nonatomic, strong) QYCLA_ConfessionCommentModel *qyParm_commentModel;

- (void)XZ_layoutWithCommentModel:(QYCLA_ConfessionCommentModel *)qyParm_commentModel;

@end

NS_ASSUME_NONNULL_END
