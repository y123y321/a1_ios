
#import "QYCLA_SignInBaseCell.h"
#import "QYCLA_SigninBaseModel.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_SignInBaseCell()

@property (nonatomic, weak) UIView *centView;
@property (nonatomic, weak) UIImageView *qyParm_iconImage;

@property (nonatomic, weak) UILabel *detailLabel;

@property (nonatomic, weak) UIImageView *dayIcon;
@property (nonatomic, weak) UILabel *dayLab;


@end

@implementation QYCLA_SignInBaseCell


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIView *cenView = [UIView new];
    cenView.backgroundColor = kBackgroundColor;
    cenView.layer.cornerRadius = kScaleWidth(6);
    [self.contentView addSubview:cenView];
    self.centView = cenView;
    
    cenView.whc_Size(kScaleWidth(44), kScaleWidth(68)).whc_CenterX(0).whc_TopSpace(0);
    
    UIImageView *centIMG = [UIImageView qyFunc_markImageByName:kHMD("task_jf2")];

    centIMG.contentMode = UIViewContentModeScaleAspectFill;
    [cenView addSubview:centIMG];
    self.qyParm_iconImage = centIMG;
    centIMG.whc_SizeWH(kScaleWidth(24)).whc_CenterX(0).whc_TopSpace(kScaleWidth(10));
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    self.detailLabel = lab1;
    lab1.textAlignment = NSTextAlignmentCenter;
    [cenView addSubview:lab1];
    lab1.whc_TopSpaceToView(kScaleWidth(6), centIMG).whc_LeftSpace(0).whc_RightSpace(0);
    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    self.dayLab = lab2;
    lab2.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:lab2];
    lab2.whc_TopSpaceToView(kScaleWidth(6), cenView).whc_LeftSpace(0).whc_RightSpace(0);

    UIImageView *img12 = [UIImageView qyFunc_markImageByName:kHMD("task_gy")];

    self.dayIcon = img12;
    [self.contentView addSubview:img12];
    img12.hidden = true;
    img12.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(8), cenView).whc_SizeWH(kScaleWidth(12));
    
}



- (void)qyFunc_setCellDataWithModel:(YZESigninConfigBaseModel *)model :(QYCLA_SigninBaseModel *)model2{
    self.dayIcon.hidden = true;

    
    NSInteger signindTotalDay = [model2.user_signin_serial_total integerValue];
    NSInteger today = [model.user_signin_serial_total integerValue];
    BOOL qyParm_todayIsSigned = [model2.today_is_signin isEqualToString:@"Y"];


    
    
    self.dayLab.text = kstrForMat(model.user_signin_serial_total, @"天");

    if (today <= signindTotalDay) {
        self.dayIcon.hidden = false;
        self.dayLab.text = @"";


        self.centView.backgroundColor = kColor(0xFFBF3C);
        self.dayLab.textColor = kColor(0xFFBF3C);
        self.detailLabel.textColor = kWhiteColor;
    } else {
        self.centView.backgroundColor = kBackgroundColor;
        self.dayLab.textColor = kTitleColor666;
        self.detailLabel.textColor = kTitleColor999;
    }

    if (!qyParm_todayIsSigned && signindTotalDay + 1 == today) {
        self.dayLab.text = @"今天";
        self.dayIcon.hidden = true;
        
        self.centView.backgroundColor = kColor(0xFFBF3C);
        self.dayLab.textColor = kColor(0xFFBF3C);
        self.detailLabel.textColor = kWhiteColor;
    }

    
    
    
    BOOL qyParm_isSpecial = [model.user_signin_special_flg isEqualToString:@"Y"];

    if (qyParm_isSpecial) {
        self.detailLabel.text = @"宝箱";
        if (qyParm_todayIsSigned && today == signindTotalDay) {
            self.qyParm_iconImage.image = kIMAGEMake(kHMD("signin_treasure_chest_unlock"));
        } else {
            self.qyParm_iconImage.image = kIMAGEMake(kHMD("signin_treasure_chest_lock"));
        }
    } else {
        self.qyParm_iconImage.image = kIMAGEMake(kHMD("task_jf2"));

        self.detailLabel.text = [NSString stringWithFormat:@"+%@", model.user_signin_score];
    }

    
}


@end
