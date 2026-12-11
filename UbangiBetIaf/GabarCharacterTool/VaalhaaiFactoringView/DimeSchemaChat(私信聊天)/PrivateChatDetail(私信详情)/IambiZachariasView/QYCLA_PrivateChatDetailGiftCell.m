
#import "QYCLA_PrivateChatDetailGiftCell.h"
#import "QYCLA_GradientView.h"
@interface QYCLA_PrivateChatDetailGiftCell ()

@property (nonatomic, weak) QYCLA_GradientView *qyParm_giftView;
@property (nonatomic, weak) UILabel *qyParm_giftLabel;
@property (nonatomic, weak) UILabel *qyParm_expLabel;
@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailGiftLayout *layout;

@end
static NSString * const reuseId = @"QYCLA_PrivateChatDetailGiftCell";
@implementation QYCLA_PrivateChatDetailGiftCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailGiftCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailGiftCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
    
    UILabel *qyParm_giftLabel = [[UILabel alloc] init];
    qyParm_giftLabel.textColor = kColor(0xffffff);
    qyParm_giftLabel.font = kGlobelRegularFont(13);
    [self.qyParm_bubbleImageView addSubview:qyParm_giftLabel];
    self.qyParm_giftLabel = qyParm_giftLabel;
    
    UILabel *qyParm_expLabel = [[UILabel alloc] init];
    qyParm_expLabel.textColor = kColor(0xffffff);
    qyParm_expLabel.font = kGlobelRegularFont(11);
    [self.qyParm_bubbleImageView addSubview:qyParm_expLabel];
    self.qyParm_expLabel = qyParm_expLabel;
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    
    [self.qyParm_expLabel setTextColor:layout.qyParm_isSendBySelf?kColor(0xffffff):kColor(0x2b273a)];
    [self.qyParm_giftLabel setTextColor:layout.qyParm_isSendBySelf?kColor(0xffffff):kColor(0x2b273a)];
    
    self.layout = (QYCLA_PrivateChatDetailGiftLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.qyParm_giftLabel.text = self.layout.qyParm_giftString;
 
    self.qyParm_expLabel.text = self.layout.qyParm_expString;
    
    NSString *url = [NSString stringWithFormat:@"%@", layout.qyParm_chatModel.gift.giftLogo];
    
    [self.qyParm_giftImageView qyFunc_setImageWithUrl:url];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    self.qyParm_giftLabel.frame = self.layout.qyParm_giftLabelLayout;
    
    self.qyParm_expLabel.frame = self.layout.qyParm_expLabelLayout;
    
    self.qyParm_giftImageView.frame = self.layout.qyParm_giftImageViewLayout;
    
}
@end
