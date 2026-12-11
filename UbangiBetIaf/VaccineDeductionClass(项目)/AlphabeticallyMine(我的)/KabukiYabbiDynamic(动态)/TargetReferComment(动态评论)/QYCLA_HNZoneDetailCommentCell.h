typedef NS_ENUM(NSInteger, TTZZoneDetailCommentCellClickType) {
    TTZZoneDetailCommentCellClickFollow,
    TTZZoneDetailCommentCellClickReply
};
#import <UIKit/UIKit.h>
#import "QYCLA_HNZoneDetailCommentLayout.h"
@class QYCLA_UserInfoBaseLevelView;
@class QYCLA_CustomButton;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneDetailCommentCell : UITableViewCell

@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) YYLabel *qyParm_commentLabel;
@property (nonatomic, weak) UIView *qyParm_replyButton;
@property (nonatomic, weak) YYLabel *qyParm_replyLabel;
@property (nonatomic, weak) UILabel *qyParm_totalReplyLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_followButton;
@property (nonatomic, strong) QYCLA_HNZoneDetailCommentLayout *layout;

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellWithLayout:(QYCLA_HNZoneDetailCommentLayout *)layout;

@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_HNZoneDetailCommentLayout *layout);

@end

NS_ASSUME_NONNULL_END
