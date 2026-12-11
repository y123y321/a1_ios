
#import "QYCLA_XZCommentCell.h"
#import "QYCLA_XZConDetailCommentLayout.h"
#import "QYCLA_UserInfoBaseLevelView.h"

@interface QYCLA_XZCommentCell ()



@end

@implementation QYCLA_XZCommentCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.qyParm_lineView = [[UIView alloc] init];
        self.qyParm_lineView.backgroundColor = kBackgroundColor;
        [self.contentView addSubview:self.qyParm_lineView];
        
    }
    return self;
}

- (void)qyFunc_setCellWithLayout:(QYCLA_XZConDetailCommentLayout *)layout {
    
    self.qyParm_NewLayout = layout;
    
    QYCLA_ConfessionCommentModel *qyParm_commentModel = _qyParm_NewLayout.qyParm_commentModel;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_commentModel.user_avatar];
    
    self.qyParm_nicknameLabel.text = layout.qyParm_nicknameString;
    
    
    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_commentModel.user_rich_level qyParm_charm:qyParm_commentModel.user_charm_level jw:qyParm_commentModel.user_nobility_source];
    [self.qyParm_userLevelView setOrigin:layout.qyParm_userLevelViewLayout.origin];
    
    
    self.qyParm_timeLabel.text = [qyParm_commentModel.love_wall_reply_create_time qyFunc_returnChatDateFromTimeStamp];;
    
    self.qyParm_commentLabel.frame = layout.qyParm_commentLabelLayout;
    self.qyParm_commentLabel.textLayout = layout.qyParm_commentTextLayout;
    
    if (self.cellType == XZCommentCellTypeDefault) {
        if ([qyParm_commentModel.love_wall_reply_number integerValue] > 0) {
            self.qyParm_replyLabel.origin = layout.qyParm_replyLabelLayout.origin;
            self.qyParm_replyLabel.size = layout.qyParm_replyLabelLayout.size;
            self.qyParm_replyLabel.textLayout = layout.qyParm_replyTextLayout;
            self.qyParm_totalReplyLabel.text = layout.qyParm_totalReplyString;
        } else {
            self.qyParm_replyLabel.frame = CGRectZero;
            self.qyParm_replyLabel.text = @"";




            self.qyParm_totalReplyLabel.text = @"";




        }
    } else {
        self.qyParm_replyLabel.frame = CGRectZero;
        self.qyParm_replyLabel.text = @"";




        self.qyParm_totalReplyLabel.text = @"";




    }
}


- (void)buttonClick {
    if (self.qyParm_new_avatarHandler) {
        self.qyParm_new_avatarHandler(self.qyParm_NewLayout);
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.qyParm_NewLayout.qyParm_avatarImageViewLayout;
    
    self.qyParm_nicknameLabel.frame = self.qyParm_NewLayout.qyParm_nicknameLabelLayout;
    
    self.qyParm_sexImageView.frame = self.qyParm_NewLayout.qyParm_sexImageViewLayout;
    
    if (self.cellType == XZCommentCellTypeDefault) {
        self.qyParm_replyButton.frame = self.qyParm_NewLayout.qyParm_replyButtonLayout;
        self.qyParm_totalReplyLabel.frame = self.qyParm_NewLayout.qyParm_totalReplyLabelLayout;
        self.qyParm_timeLabel.frame = self.qyParm_NewLayout.qyParm_timeLabelLayout;
        self.qyParm_lineView.frame = CGRectMake(0, self.contentView.height - 1, self.width, 1);
    } else {
        self.qyParm_timeLabel.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_commentLabel.bottom + kScaleWidth(5), self.qyParm_NewLayout.qyParm_timeLabelLayout.size.width, self.qyParm_NewLayout.qyParm_timeLabelLayout.size.height);
        self.qyParm_lineView.frame = CGRectMake(0, self.contentView.height - kScaleWidth(10), self.width, kScaleWidth(10));
        
    }
}

@end
