#define COMMENT_REPLY_AVATAR_WIDTH_HEIGHT kScaleWidth(40)
#import <Foundation/Foundation.h>
#import "HNCommentReplyModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNCommentReplyLayout : NSObject
@property (nonatomic, assign, readonly) CGRect qyParm_userLevelViewLayout;

@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_nicknameLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_sexImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_richLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_charmLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_timeLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_replyLabelLayout;
@property (nonatomic, strong) YYTextLayout *qyParm_replyTextLayout;
@property (nonatomic, assign, readonly) CGFloat cellHeight;

@property (nonatomic, strong, readonly) NSURL *qyParm_avatarUrl;
@property (nonatomic, copy, readonly) NSString *qyParm_nicknameString;
@property (nonatomic, copy, readonly) NSString *qyParm_rich;
@property (nonatomic, copy, readonly) NSString *qyParm_charm;
@property (nonatomic, copy, readonly) NSString *qyParm_ageString;


@property (nonatomic, strong) HNCommentReplyModel *qyParm_replyModel;

- (void)qyFunc_layoutWithReplyModel:(HNCommentReplyModel *)qyParm_replyModel;

@end

NS_ASSUME_NONNULL_END

 








