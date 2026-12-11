
#import "SWEET_GiftHeadlineCell.h"
#import "WHC_AutoLayout.h"
#import "SWEETGiftHeadLineModel.h"
#import "UIScrollView+EmptyDataSet.h"

@interface SWEET_GiftHeadlineCell()
@property(nonatomic, weak) UIView *qyParm_bgView;

@property(nonatomic, weak) UILabel *qyParm_timeLab;
@property(nonatomic, weak) UILabel *qyParm_contentLab;


@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_leftUserImg;
@property(nonatomic, weak) UIImageView *qyParm_giftImg;
@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_rightUserImg;

@property(nonatomic, copy) NSString *qyParm_sendId;
@property(nonatomic, copy) NSString *getId;
@end

@implementation SWEET_GiftHeadlineCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupView];
        self.backgroundColor = kBackgroundColor;
    }
    return self;
}



- (void)setupView {
    UIView *view = [UIView new];
    view.backgroundColor = kWhiteColor;
    [self.contentView addSubview:view];
    self.qyParm_bgView = view;
    view.whc_Size(kScaleWidth(343), kScaleWidth(128)).whc_Center(0, 0);
    
    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor999;
    lab.font = kGlobelRegularFont(10);
    [self.contentView addSubview:lab];
    self.qyParm_timeLab = lab;
    

    
    UILabel *lab1 = [UILabel new];
    lab1.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:lab1];
    self.qyParm_contentLab = lab1;
    
    MJWeakSelf
    QYCLA_BUserImageView *img1 = [QYCLA_BUserImageView new];
    img1.contentMode = UIViewContentModeScaleAspectFill;

    img1.userInteractionEnabled = true;
    [img1 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf pushUserHome:true];
    }]];
     
     
    self.qyParm_leftUserImg = img1;
    QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
    img2.contentMode = UIViewContentModeScaleAspectFill;

    img2.userInteractionEnabled = true;
    [img2 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf pushUserHome:false];
    }]];

    self.qyParm_rightUserImg = img2;
    
    UIImageView *img = [UIImageView new];
    self.qyParm_giftImg = img;
    

    UIImageView *xin1 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("giftheadrank_left_xin"))];
    [self.contentView addSubview:xin1];
    UIImageView *xin2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("giftheadrank_right_xin"))];
    [self.contentView addSubview:xin2];

    [self.contentView addSubview:img1];
    [self.contentView addSubview:img2];
    [self.contentView addSubview:img];

    
    UILabel *lab2 = [UILabel new];
    lab2.backgroundColor = kRGBColor(0xFF71B4, 0.15);
    lab2.textColor = kPinkColor;
    lab2.font = kGlobelRegularFont(12);
    lab2.text = @"围观";
    lab2.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:lab2];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [lab2 updateCornerRadius:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(0, 12, 12, 0);
        }];
    });
    
    UIImageView *rankBg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("giftheadrank_1"))];

    [self.contentView addSubview:rankBg];
    self.qyParm_rankImg = rankBg;
    lab.whc_LeftSpaceEqualViewOffset(view,8).whc_TopSpaceEqualViewOffset(view, 5);
    lab2.whc_RightSpaceEqualViewOffset(view,0).whc_TopSpaceEqualViewOffset(view, 0).whc_Size(kScaleWidth(60), kScaleWidth(24));

    CGFloat space = kScaleWidth(13);
    img.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_CenterX(0).whc_TopSpaceEqualViewOffset(view, kScaleWidth(25));
    xin1.whc_RightSpaceToView(space, img).whc_CenterYToView(0, img);
    xin2.whc_LeftSpaceToView(space, img).whc_CenterYToView(0, img);

    img1.whc_RightSpaceToView(space, xin1).whc_CenterYToView(0, img).whc_Size(kScaleWidth(48), kScaleWidth(48));
    img2.whc_LeftSpaceToView(space, xin2).whc_CenterYToView(0, img).whc_SizeEqualView(img1);
    
    rankBg.whc_CenterToView(CGPointZero, img1).whc_Size(kScaleWidth(62), kScaleWidth(62));

    lab1.whc_TopSpaceToView(1, img).whc_BottomSpaceEqualView(view).whc_LeftSpaceEqualView(view).whc_RightSpaceEqualView(view);
    
}

- (void)pushUserHome:(BOOL)qyParm_isLeft {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:qyParm_isLeft?self.qyParm_sendId:self.getId];

}

- (void)setDataModel:(SWEETGiftHeadLineModel *)model{
    self.qyParm_sendId = model.send_user_id;
    self.getId = model.get_user_id;
    [self.qyParm_leftUserImg qyFunc_setImageWithUrl:model.send_user_avatar];
    [self.qyParm_rightUserImg qyFunc_setImageWithUrl:model.get_user_avatar];
    [self.qyParm_timeLab setText:[model.gift_top_msg_create_time qyFunc_returnChatDateFromTimeStamp]];
    [self.qyParm_giftImg qyFunc_setImageWithUrl:model.gift_logo];
    
    NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:[model.send_user_nickname qyFunc_returnMaxLengthStr:5] color:kTitleColor222 font:kGlobelRegularFont(12)];
    [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"对" color:kPinkColor font:kGlobelRegularFont(12)]];
    
    NSString *str = [NSString stringWithFormat:@"%@%@，壕刷 ",[model.get_user_nickname qyFunc_returnMaxLengthStr:5],model.send_gift_text];
    NSString *str2 = [NSString stringWithFormat:@"%@x%@ ",model.gift_name,model.gift_number];

    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str color:kTitleColor222 font:kGlobelRegularFont(12)];
    [attr appendAttributedString: [QYCLA_YZEGlobalTool qyFunc_markString:str2 color:kPinkColor font:kGlobelRegularFont(12)]];
    [attr1 appendAttributedString:attr];
    self.qyParm_contentLab.attributedText = attr1;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    [self.qyParm_bgView qyFunc_cornerAllCornersWithCornerRadius:12];
    [self.qyParm_leftUserImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
    [self.qyParm_rightUserImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(24)];
}



- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
