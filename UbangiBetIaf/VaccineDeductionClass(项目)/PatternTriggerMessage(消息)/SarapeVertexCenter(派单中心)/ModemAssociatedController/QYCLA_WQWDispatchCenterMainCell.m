
#import "QYCLA_WQWDispatchCenterMainCell.h"
#import "QYCLA_DispathcCenterModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomTool.h"


@interface QYCLA_WQWDispatchCenterMainCell()
@property (strong, nonatomic) QYCLA_DispathcCenterModel *model;


@property (weak, nonatomic) UIImageView *qyParm_userImg;
@property (weak, nonatomic) UILabel *qyParm_userNameLab;
@property (weak, nonatomic) UILabel *qyParm_timeLab;



@property (weak, nonatomic) UILabel *qyParm_skillNameLab;
@property (weak, nonatomic) UILabel *qyParm_skillAccompanyLab;
@property (weak, nonatomic) UILabel *qyParm_skillCoinLab;
@property (weak, nonatomic) UILabel *qyParm_skillUnitLab;
@property (weak, nonatomic) UILabel *qyParm_remarkLab;

@property (weak, nonatomic) UIButton *qyParm_roomBtn;
@end

@implementation QYCLA_WQWDispatchCenterMainCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = kBackgroundColor;
    
    UIView *bgView = [UIView new];
    [self.contentView addSubview:bgView];
    bgView.backgroundColor = kWhiteColor;
    
    UIImageView *img1 = [UIImageView new];
    self.qyParm_userImg = img1;
    [bgView addSubview:img1];
    kCornerViewBorderRadius(img1, kScaleWidth(24), 0, [UIColor clearColor]);
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    self.qyParm_userNameLab = lab1;
    [bgView addSubview:lab1];
    
    UILabel *lab2 = [UILabel new];
    lab2.font = kGlobelMediumFont(14);
    self.qyParm_timeLab = lab2;
    [bgView addSubview:lab2];
    
    UILabel *line1 = [UILabel new];
    line1.backgroundColor = kLineColor;
    [bgView addSubview:line1];
    
    
    UILabel *lab3 = [UILabel new];
    UILabel *lab4 = [UILabel new];
    UILabel *lab5 = [UILabel new];
    UILabel *lab6 = [UILabel new];
    UILabel *lab7 = [UILabel new];
    [bgView addSubview:lab3];
    [bgView addSubview:lab4];
    [bgView addSubview:lab5];
    [bgView addSubview:lab6];
    [bgView addSubview:lab7];

    self.qyParm_skillNameLab = lab3;
    self.qyParm_skillAccompanyLab = lab4;
    self.qyParm_skillCoinLab = lab5;
    self.qyParm_skillUnitLab = lab6;
    self.qyParm_remarkLab = lab7;
    lab7.numberOfLines = 0;

    lab4.hidden = lab6.hidden = true;

    bgView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpace(12);
    img1.whc_TopSpace(kMargin16).whc_LeftSpace(kMargin16).whc_Size(kScaleWidth(48), kScaleWidth(48));
    lab2.whc_RightSpace(kMargin16).whc_CenterYToView(0, img1).whc_WidthAuto();
    lab1.whc_CenterYToView(0, img1).whc_LeftSpaceToView(8, img1).whc_RightSpace(kScaleWidth(100));
    
    line1.whc_TopSpaceToView(kMargin16, img1).whc_CenterX(0).whc_Size(kScaleWidth(311), 1);
    
    CGFloat space = kScaleWidth(12);
    lab3.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(kMargin16, line1).whc_RightSpaceEqualView(line1);
//    lab4.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(space, lab3).whc_RightSpaceEqualView(line1);
    lab5.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(space, lab3).whc_RightSpaceEqualView(line1);
//    lab5.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(space, lab4).whc_RightSpaceEqualView(line1);
//    lab6.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(space, lab5).whc_RightSpaceEqualView(line1);
    lab7.whc_LeftSpaceEqualView(line1).whc_TopSpaceToView(space, lab5).whc_RightSpaceEqualView(line1).whc_HeightAuto();

    
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [bgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    });

    UIButton *botBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"抢单"];
    [bgView addSubview:botBtn];
    [botBtn addTarget:self action:@selector(roomClick:) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_roomBtn = botBtn;
    botBtn.whc_Size(kScaleWidth(76), kScaleWidth(28)).whc_RightSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(12), lab7);
    botBtn.backgroundColor = kThemeColor;
    kCornerViewBorderRadius(botBtn, kScaleWidth(14), 0, [UIColor clearColor]);
    bgView.whc_BottomSpaceEqualViewOffset(botBtn, -kScaleWidth(20));

}

- (void)setDataModel:(QYCLA_DispathcCenterModel *)model{
    self.model = model;

    
    [_qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    _qyParm_userNameLab.text = model.user_nickname;
    _qyParm_remarkLab.attributedText = [self backAttr:@"他的期望：" :model.wish_desc.isNotBlank?model.wish_desc:@"无"];
    _qyParm_skillNameLab.attributedText = [self backAttr:@"技能：" :model.skill_name];
//    _qyParm_skillAccompanyLab.attributedText = [self backAttr:@"陪伴方式：" :model.accompany_type];
//    _qyParm_skillUnitLab.attributedText = [self backAttr:@"陪伴时长：" :model.skill_unit];
    _qyParm_skillCoinLab.attributedText = [self backAttr:@"订单金额：" :model.order_coin];
    
    
    _qyParm_timeLab.text = model.status;
    if (model.countdown > 0) {
        _qyParm_timeLab.textColor = kTitleColor222;
    }else{
        _qyParm_timeLab.textColor = kTitleColor999;
        _qyParm_timeLab.text = @"已过期";
    }
    
    self.qyParm_roomBtn.whc_Height(0);
    self.qyParm_roomBtn.userInteractionEnabled = false;
    if (model.room_id.isNotBlank) {
        _qyParm_timeLab.text = model.status;
    }else {
        if ([model.accept_status isEqualToString:kHMD("acceptable")]) {

            self.qyParm_roomBtn.userInteractionEnabled = true;
            self.qyParm_roomBtn.whc_Height(kScaleWidth(28));
            [self.qyParm_roomBtn setBackgroundColor:kThemeColor];
            
            if([model.order_category isEqualToString:@"heartbeat_order"]){
                _qyParm_timeLab.text = @"";
            }

        }else{
            [self.qyParm_roomBtn setBackgroundColor:kColor(0xCCCBD0)];
        }
        
    }
}

- (void)setQyParm_timeString:(NSString *)time{
    _qyParm_timeLab.text = time;
    if ([time isEqualToString:@"已过期"]) {
        self.qyParm_roomBtn.whc_Height(0);
    }
}

- (NSAttributedString *)backAttr:(NSString *)str1 :(NSString *)str2 {
    NSMutableAttributedString *att1 = [[NSMutableAttributedString alloc]initWithString:str1];
    att1.yy_font = kRegularF14;
    att1.yy_color = kTitleColor666;
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str2 color:kTitleColor999 font:kRegularF14]];
    return att1;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)roomClick:(UIButton *)sender {
    [self.qyParm_roomBtn setBackgroundColor:kColor(0xCCCBD0)];
    self.qyParm_roomBtn.userInteractionEnabled = false;
    if (self.clickQiangdan) {
        self.clickQiangdan(self.model.release_order_id);
    }
}
- (void)qyFunc_pushRoom{
    [self roomClick:nil];
}


@end
