
#import "QYCLA_PrivateChatDetailMatchCell.h"
#import "QYCLA_PrivateChatDetailMatchLayout.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PrivateChatDetailMatchCell ()
@property (nonatomic, weak) YYLabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailMatchLayout *qyParm_orderLayout;


@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_leftUserImg;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_rightUserImg;

@property (nonatomic, weak) UILabel *qyParm_contentLab;

@end


static NSString * const reuseId = @"QYCLA_PrivateChatDetailMatchCell";
@implementation QYCLA_PrivateChatDetailMatchCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailMatchCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailMatchCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];

    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = [UIColor clearColor];
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    UIImageView *imgbg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("mesg_list_suc_bg"))];

    [containerView addSubview:imgbg];
    [imgbg whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [containerView addSubview:img];
    self.qyParm_leftUserImg = img;
    QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
    img2.contentMode = UIViewContentModeScaleAspectFill;

    [containerView addSubview:img2];
    self.qyParm_rightUserImg = img2;

    containerView.whc_Size(kScaleWidth(343), kScaleWidth(74)).whc_Center(0, 0);
    
    UIImageView *img6 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("mesg_list_success_icon"))];

    [containerView addSubview:img6];
    
    
    img.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(12));
    img2.whc_SizeEqualView(img).whc_CenterY(0).whc_LeftSpace(kScaleWidth(50));
    img6.whc_RightSpace(8).whc_TopSpace(8);
    
    UILabel *titLab = [UILabel new];
    titLab.text = @"匹配成功";
    titLab.textColor = kTitleColor222;
    titLab.font = kGlobelRegularFont(14);
    [containerView addSubview:titLab];
    
    
    UILabel *titLab2 = [UILabel new];
    titLab2.textColor = kTitleColor999;
    titLab2.font = kGlobelRegularFont(12);
    [containerView addSubview:titLab2];
    self.qyParm_contentLab = titLab2;
    titLab.whc_LeftSpace(kScaleWidth(110)).whc_TopSpaceEqualView(img);
    titLab2.whc_LeftSpace(kScaleWidth(110)).whc_BottomSpaceEqualView(img);

    
    UIImageView *statImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("match_stat_icon"))];

    [containerView addSubview:statImg];
    statImg.whc_Size(8, 8).whc_LeftSpaceToView(3, titLab).whc_TopSpaceEqualViewOffset(titLab, -2);
    
    kCornerViewBorderRadius(img, kScaleWidth(24), 1, [UIColor blackColor]);
    kCornerViewBorderRadius(img2, kScaleWidth(24), 1, [UIColor blackColor]);
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.qyParm_orderLayout = (QYCLA_PrivateChatDetailMatchLayout *)layout;
    
    [self.qyParm_contentLab setText:layout.qyParm_chatModel.content];
    [self.qyParm_leftUserImg qyFunc_setImageWithUrl:layout.qyParm_chatModel.fromUser.user_avatar];
    [self.qyParm_rightUserImg qyFunc_setImageWithUrl:layout.qyParm_chatModel.toUser.user_avatar];
    self.qyParm_avatarView.hidden = YES;
}



- (void)layoutSubviews {
    [super layoutSubviews];

}




- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
