
#import "QYCLA_PrivateChatDetailBtwCell.h"
#import "QYCLA_PrivateChatDetailBtwLayout.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_PrivateChatDetailBtwCell ()

@property (nonatomic, strong) QYCLA_PrivateChatDetailBtwLayout *qyParm_orderLayout;

@property (nonatomic, weak) UIImageView *qyParm_contentImg;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_centerImg;

@property (nonatomic, weak) UILabel *qyParm_contentLab;
@property (nonatomic, weak) UILabel *qyParm_contentLab2;

@property (nonatomic, weak) UIButton *qyParm_leftBtn;
@property (nonatomic, weak) UIButton *qyParm_rightBtn;

@end


static NSString * const reuseId = @"QYCLA_PrivateChatDetailBtwCell";
@implementation QYCLA_PrivateChatDetailBtwCell

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailBtwCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailBtwCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    

    UIImageView *bg1 = [UIImageView new];
    [self.contentView addSubview:bg1];
    self.qyParm_contentImg = bg1;
    
    QYCLA_BUserImageView *bg2 = [QYCLA_BUserImageView new];
    bg2.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:bg2];
    self.qyParm_centerImg = bg2;

    UILabel *lab1 = [UILabel new];
    self.qyParm_contentLab = lab1;
    lab1.textAlignment = NSTextAlignmentCenter;
    lab1.numberOfLines = 0;
    [self.contentView addSubview:lab1];
    
    UILabel *lab21 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(10)];
    lab21.textAlignment = NSTextAlignmentCenter;
    lab21.numberOfLines = 0;
    self.qyParm_contentLab2 = lab21;
    [self.contentView addSubview:lab21];

    UIButton *but1 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"拒绝"];
    self.qyParm_leftBtn = but1;
    UIButton *but2 = [UIButton newBtnByPram:kColor(0xD57900) font:kGlobelMediumFont(11) title:@"同意"];
    self.qyParm_rightBtn = but2;
    
    [self.contentView addSubview:but1];
    [self.contentView addSubview:but2];
    but1.alpha = but2.alpha = 0;

    
    but1.backgroundColor = kColor(0xED7FFF);
    but2.backgroundColor = kYellowColor;

    but1.whc_Size(kScaleWidth(68), kScaleWidth(28)).whc_BottomSpaceEqualViewOffset(bg1, kMargin15);
    but2.whc_SizeEqualView(but1).whc_CenterYToView(0, but1);
    
    but1.layer.cornerRadius = kScaleWidth(14);
    but2.layer.cornerRadius = kScaleWidth(14);
    
    [but1 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
    but1.tag = 9999;
    [but2 addTarget:self action:@selector(touchLeft:) forControlEvents:UIControlEventTouchUpInside];
    
    UIImageView *coin = [UIImageView qyFunc_markImageByName:kHMD("coin_icon")];
    [self addSubview:coin];
    
    UILabel *lab2321 = [UILabel newLabByColor:kPinkColor font:kGlobelRegularFont(12)];
    [self addSubview:lab2321];
    coin.whc_TopSpaceToView(2, bg2).whc_LeftSpaceEqualViewOffset(bg2, -6).whc_SizeWH(kMargin16);
    lab2321.whc_CenterYToView(0, coin).whc_LeftSpaceToView(3, coin);
    
    coin.hidden = lab2321.hidden = true;
    coin.tag = 111111;
    lab2321.tag = 111112;
}


- (void)touchLeft:(UIButton *)sender {
    
    if (sender.alpha == 1) {
        if (self.layout.qyParm_chatModel.intimacy_relation.operate_status.integerValue < 4) {
            if (self.btwCellDelegate && [self.btwCellDelegate respondsToSelector:@selector(qyFunc_cellDidTouchToAgreeWithLayout:indexPath:isAgree:)]) {
                [self.btwCellDelegate qyFunc_cellDidTouchToAgreeWithLayout:self.layout indexPath:self.indexPath isAgree:!(sender.tag == 9999)];
            }
        }else{
            if (self.btwCellDelegate && [self.btwCellDelegate respondsToSelector:@selector(qyFunc_cellDidTouchToSpiltWithLayout:indexPath:isAgree:)]) {
                [self.btwCellDelegate qyFunc_cellDidTouchToSpiltWithLayout:self.layout indexPath:self.indexPath isAgree:!(sender.tag == 9999)];
            }
        }
    }
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.qyParm_orderLayout = (QYCLA_PrivateChatDetailBtwLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];


    [self viewWithTag:111111].hidden = [self viewWithTag:111112].hidden = true;

    if ([layout.qyParm_chatModel.intimacy_relation.operate_status integerValue]<4) {
        [self.qyParm_centerImg qyFunc_setImageWithUrl:layout.qyParm_chatModel.intimacy_relation.relation_gift_url];

        if (layout.qyParm_isSendBySelf) {
            self.qyParm_centerImg.backgroundColor = [UIColor whiteColor];
            self.qyParm_contentImg.image = kIMAGEMake(kHMD("btw_chat2"));

            
            NSMutableAttributedString *att1 = [NSMutableAttributedString new];
            [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"“%@”",layout.qyParm_chatModel.intimacy_relation.declaration] color:kYellowColor font:kGlobelMediumFont(10)]];
            self.qyParm_contentLab.attributedText = att1;
            NSMutableAttributedString *att2 = [NSMutableAttributedString new];
            [att2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat: @"对方在%@前未处理，则自动失效",[layout.qyParm_chatModel.intimacy_relation.end_time qyFunc_returnDateFromTimeStampByDateFormat:@"MM月dd日 HH:mm"]] color:kWhiteColor font:kGlobelMediumFont(10)] ];
            self.qyParm_contentLab2.attributedText = att2;
        }else{
            [self viewWithTag:111111].hidden = [self viewWithTag:111112].hidden = false;
            UILabel *lab = [self viewWithTag:111112];
            lab.text = layout.qyParm_chatModel.intimacy_relation.intimacy_log_coin;

            self.qyParm_centerImg.backgroundColor = [UIColor clearColor];
            self.qyParm_contentImg.image = kIMAGEMake(kHMD("btw_chat1"));

            
            NSMutableAttributedString *att1 = [NSMutableAttributedString new];
            [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"我发起与你的结成申请。" color:kWhiteColor font:kGlobelMediumFont(10)]];
            [att1 insertAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(layout.qyParm_chatModel.intimacy_relation.relation_name, @"关系") color:kYellowColor font:kGlobelMediumFont(10)] atIndex:6];
            self.qyParm_contentLab.attributedText = att1;
            self.qyParm_contentLab2.text = [NSString stringWithFormat:@"“%@”",layout.qyParm_chatModel.intimacy_relation.declaration];
        }
    }else{
        self.qyParm_centerImg.backgroundColor = [UIColor clearColor];
        self.qyParm_contentImg.image = kIMAGEMake(kHMD("btw_chat3"));

        self.qyParm_centerImg.image = [UIImage new];
        
        NSMutableAttributedString *att1 = [NSMutableAttributedString new];
        NSString *str = [NSString stringWithFormat:@"%@申请和你解除\n",layout.qyParm_chatModel.fromUser.user_nickname];
        if (layout.qyParm_isSendBySelf) {
            str = [NSString stringWithFormat:@"已申请和%@解除\n",layout.qyParm_chatModel.toUser.user_nickname];;
        }
        [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str color:kWhiteColor font:kGlobelMediumFont(10)]];
        [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(layout.qyParm_chatModel.intimacy_relation.relation_name, @"关系") color:kYellowColor font:kGlobelMediumFont(10)]];
        self.qyParm_contentLab.attributedText = att1;
        self.qyParm_contentLab2.text = @"";

    }
    

    
    if (!layout.qyParm_isSendBySelf) {
        NSInteger opesta = layout.qyParm_chatModel.intimacy_relation.operate_status.integerValue;
        switch (opesta) {
            case 0:
            case 6:
                self.qyParm_leftBtn.alpha = self.qyParm_rightBtn.alpha = 1;
                self.qyParm_leftBtn.whc_CenterXToView(-kScaleWidth(40), self.qyParm_contentImg);
                self.qyParm_rightBtn.whc_CenterXToView(kScaleWidth(40), self.qyParm_contentImg);

                [self.qyParm_leftBtn setTitle:@"拒绝" forState:UIControlStateNormal];
                [self.qyParm_rightBtn setTitle:@"同意" forState:UIControlStateNormal];
                break;
            case 1:
            case 4:
                self.qyParm_leftBtn.alpha = 0;
                self.qyParm_rightBtn.alpha = 0.5;
                self.qyParm_rightBtn.whc_CenterXToView(0, self.qyParm_contentImg);
                [self.qyParm_rightBtn setTitle:opesta==4?@"已解除":@"已同意" forState:UIControlStateNormal];
                break;
            case 2:
            case 3:
            case 7:
                self.qyParm_leftBtn.alpha = 0.5;
                self.qyParm_rightBtn.alpha = 0;
                self.qyParm_leftBtn.whc_CenterXToView(0, self.qyParm_contentImg);
                [self.qyParm_leftBtn setTitle:opesta == 3?@"已失效":@"已拒绝" forState:UIControlStateNormal];
                break;
            default:
                self.qyParm_leftBtn.alpha = self.qyParm_rightBtn.alpha = 0;
                break;
        }
    }else{
        self.qyParm_leftBtn.alpha = self.qyParm_rightBtn.alpha = 0;
    }
    




}


- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_contentImg.frame = self.qyParm_orderLayout.qyParm_containerViewLayout;
    self.qyParm_centerImg.frame = self.qyParm_orderLayout.qyParm_centerViewLayout;
    self.qyParm_contentLab.frame = self.qyParm_orderLayout.qyParm_contentLabLayout;
    self.qyParm_contentLab2.frame = self.qyParm_orderLayout.qyParm_contentLabLayout2;
    [self.qyParm_centerImg wqw_cornerAllCornersWithCornerRadius:self.qyParm_orderLayout.qyParm_centerViewLayout.size.width/2];
}


@end
