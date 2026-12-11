
#import <UIKit/UIKit.h>
#import "QYCLA_AvatarView.h"
#import "QYCLA_BubbleView.h"
#import "QYCLA_XZLevelLabelView.h"

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_PublicHotChatBaseLayout;
@interface QYCLA_PublicHotChatBaseCell : UITableViewCell

@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;
@property (nonatomic, weak) YYLabel *nickname;

@property (nonatomic, weak) YYLabel *qyParm_contentLabel;

@property (nonatomic, weak) UIImageView *qyParm_liangImgView;
@property (nonatomic, weak) QYCLA_BubbleView *qyParm_bubbleView;

@property (nonatomic, weak) QYCLA_XZLevelLabelView *qyParm_labelView;

@property (nonatomic, copy) void (^qyParm_avatarHandler)(QYCLA_PublicHotChatBaseLayout *layout);

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setCellDataWithModel:(QYCLA_PublicHotChatBaseLayout *)layout;

@end

NS_ASSUME_NONNULL_END
