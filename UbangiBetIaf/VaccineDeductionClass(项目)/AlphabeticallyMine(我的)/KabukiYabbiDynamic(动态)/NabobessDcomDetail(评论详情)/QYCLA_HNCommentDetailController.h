
#import "QYCLA_DefaultPageController.h"

NS_ASSUME_NONNULL_BEGIN
@class HNCommentReplyModel,HNZoneDetailCommentsModel;
@interface QYCLA_HNCommentDetailController : QYCLA_DefaultPageController

@property (nonatomic, strong) NSString *qyParm_comment_id; 

@property (nonatomic, strong) NSString *qyParm_posts_id; 
@property (nonatomic, copy) void (^qyParm_returnHandler)(HNCommentReplyModel *newestReplyModel, NSInteger replyCount, HNZoneDetailCommentsModel *qyParm_commentModel);

@end

NS_ASSUME_NONNULL_END
