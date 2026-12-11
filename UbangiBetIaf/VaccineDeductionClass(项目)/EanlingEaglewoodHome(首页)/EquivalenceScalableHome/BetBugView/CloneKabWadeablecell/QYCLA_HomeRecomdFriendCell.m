
#import "QYCLA_HomeRecomdFriendCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomePlayingModel.h"

@interface QYCLA_HomeRecomdFriendCell()
@property (strong, nonatomic) UILabel *qyParm_userBg;


@property (strong, nonatomic) UIImageView *qyParm_userImg;
@property (strong, nonatomic) UILabel *qyParm_nameLab;
@property (strong, nonatomic) UILabel *qyParm_detailLab;
@property (strong, nonatomic) UILabel *qyParm_promptLab;
@property (strong, nonatomic) UIImageView *qyParm_sexImg;
@property (strong, nonatomic) UILabel *qyParm_sexLab;

@property (strong, nonatomic) UIButton *qyParm_rightBtn;

@property (strong, nonatomic) UIView *bottomView;

@property (strong, nonatomic) SDAnimatedImageView *bottomImg;
@property (strong, nonatomic) UILabel *qyParm_botLab;

@end

@implementation QYCLA_HomeRecomdFriendCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupView];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}

- (void)setupView {
    UILabel *bg = [UILabel new];
    self.qyParm_userBg = bg;
    [self.contentView addSubview:bg];
    
    UIImageView *qyParm_userImg = [UIImageView new];
    [self.contentView addSubview:qyParm_userImg];
    self.qyParm_userImg = qyParm_userImg;
    
    UILabel *lab1 = [UILabel new];
    lab1.font = kRegularF14;
    lab1.textColor = kTitleColor222;
    self.qyParm_nameLab = lab1;
    [self.contentView addSubview:lab1];
    
    UILabel *lab2 = [UILabel new];
    lab2.font = kGlobelRegularFont(12);
    lab2.textColor = kTitleColor999;
    self.qyParm_detailLab = lab2;
    [self.contentView addSubview:lab2];
    
    UILabel *lab4 = [UILabel new];
    lab4.font = kGlobelRegularFont(12);
    lab4.textColor = kTitleColor999;
    [self.contentView addSubview:lab4];
    self.qyParm_promptLab = lab4;
    
    UILabel *lab3 = [UILabel new];
    lab3.font = kGlobelMediumFont(10);
    lab3.textColor = [UIColor whiteColor];
    self.qyParm_sexLab = lab3;

    self.qyParm_sexImg = [UIImageView new];
    [self.contentView addSubview:self.qyParm_sexImg];
    [self.contentView addSubview:lab3];

    UIButton *rightBtn = [UIButton new];
    rightBtn.userInteractionEnabled = false;
    [rightBtn.titleLabel setFont:kGlobelRegularFont(12)];
    [rightBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [rightBtn setBackgroundColor:kThemeColor];
    self.qyParm_rightBtn = rightBtn;
    [self.contentView addSubview:rightBtn];
    
    
    UIImageView *botImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("wqw_home_img_projection"))];

    [self.contentView addSubview:botImg];
    

    botImg.whc_BottomSpace(0).whc_Height(kScaleWidth(8)).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16);

    bg.whc_Size(kScaleWidth(70), kScaleWidth(70)).whc_BottomSpaceToView(-kScaleWidth(17), botImg).whc_LeftSpace(kScaleWidth(24));
    qyParm_userImg.whc_Size(kScaleWidth(64), kScaleWidth(64)).whc_CenterToView(CGPointZero, bg);
    kCornerViewBorderRadius(bg, kScaleWidth(35), 1, kThemeColor);
    
    _qyParm_rightBtn.whc_RightSpace(kMargin15).whc_Size(kScaleWidth(60), kScaleWidth(25)).whc_CenterYToView(0, _qyParm_userImg);

    lab1.whc_TopSpaceEqualViewOffset(bg, 3).whc_LeftSpaceToView(15, bg);
    _qyParm_sexImg.whc_LeftSpaceToView(4, lab1).whc_Size(kScaleWidth(36), kScaleWidth(15)).whc_CenterYToView(0, lab1);
    lab3.whc_LeftSpaceEqualViewOffset(_qyParm_sexImg, kScaleWidth(17)).whc_Size(kScaleWidth(27), kSEXICONWIDTH-2).whc_CenterYToView(0, _qyParm_sexImg);
    
    lab2.whc_LeftSpaceEqualView(lab1).whc_RightSpaceToView(4, _qyParm_rightBtn).whc_TopSpaceToView(kScaleWidth(5), lab1);//.whc_CenterY(0);//


    lab4.whc_TopSpaceToView(kScaleWidth(5), lab2).whc_LeftSpaceEqualView(lab1);
    
    
    UIView *view2 = [UIView new];
    self.bottomView = view2;
    [self.contentView addSubview:view2];
    view2.whc_BottomSpaceEqualViewOffset(bg, -5).whc_Size(kScaleWidth(42), kScaleWidth(14)).whc_CenterXToView(0, bg);
    
    SDAnimatedImage *image5 = [SDAnimatedImage imageNamed:[kHMD("reconmd_bottom1.gif")qyFunc_AppendGif]];

    SDAnimatedImageView *qyParm_amplitudeView = [[SDAnimatedImageView alloc] initWithImage:image5];
    [view2 addSubview:qyParm_amplitudeView];
    self.bottomImg = qyParm_amplitudeView;
    qyParm_amplitudeView.whc_CenterY(0);
    UILabel *lab0 = [UILabel new];
    lab0.textColor = [UIColor whiteColor];
    lab0.font = kGlobelRegularFont(8);
    lab0.text = @"直播中";
    [view2 addSubview:lab0];
    self.qyParm_botLab = lab0;
    lab0.whc_Center(4, 0);
    lab0.hidden = true;
}



- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(32)];
    [self.qyParm_rightBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12.5)];
    [self.bottomView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(7)];

}


- (void)setModel:(QYCLA_HomePlayingModel *)model{


    [_qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];


    [_qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    [_qyParm_nameLab setText:model.user_nickname];
    [_qyParm_detailLab setText:model.show_title.isNotBlank?model.show_title:@"这个人很懒，什么都没有留下~"];
    if ([model.user_gender isEqualToString:kFemale]) {

        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nv"));

    } else {
        _qyParm_sexImg.image = kIMAGEMake(kHMD("recommnd_friend_nan"));

    }

    if ([model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        [_qyParm_rightBtn setTitle:@"围观" forState:UIControlStateNormal];
    }else{
        [_qyParm_rightBtn setTitle:@"去找TA" forState:UIControlStateNormal];
    }

    

    
    if ([model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        NSString *str = @"我在 直播间 等你哟~";
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]initWithString:str];
        [attr yy_setColor:kPinkColor range:[str rangeOfString:@"直播间"]];
        [_qyParm_promptLab setAttributedText:attr];
        
        self.qyParm_userBg.layer.borderColor = kPinkColor.CGColor;
        self.bottomView.backgroundColor = kPinkColor;
        self.qyParm_botLab.hidden = false;
        SDAnimatedImage *image5 = [SDAnimatedImage imageNamed:[kHMD("reconmd_bottom2.gif")qyFunc_AppendGif]];

        self.bottomImg.image = image5;
        self.bottomImg.whc_LeftSpace(kScaleWidth(6)).whc_Size(kScaleWidth(3), kScaleWidth(3));
    }else{
        NSString *str = [NSString stringWithFormat:@"正在 %@",model.light_show_name];
        NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]initWithString:str];
        [attr yy_setColor:kThemeColor range:[str rangeOfString:model.light_show_name]];
        [_qyParm_promptLab setAttributedText:attr];
        
        self.qyParm_userBg.layer.borderColor = kThemeColor.CGColor;
        self.bottomView.backgroundColor = kThemeColor;
        self.qyParm_botLab.hidden = true;
        SDAnimatedImage *image5 = [SDAnimatedImage imageNamed:[kHMD("reconmd_bottom1.gif")qyFunc_AppendGif]];

        self.bottomImg.image = image5;
        self.bottomImg.whc_LeftSpace(kScaleWidth(12)).whc_Size(kScaleWidth(17), kScaleWidth(10));
    }
    
    
    
}


- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
