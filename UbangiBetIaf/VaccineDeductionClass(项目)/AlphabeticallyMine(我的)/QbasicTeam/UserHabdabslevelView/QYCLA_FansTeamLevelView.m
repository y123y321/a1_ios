
#import "QYCLA_FansTeamLevelView.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_FansTeamLevelView()

@property(nonatomic, strong) UIImageView *leveBgImg;
@property(nonatomic, strong) UILabel *teamNameLab;
@property(nonatomic, strong) UILabel *leveLab;

@end

@implementation QYCLA_FansTeamLevelView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *img = [UIImageView new];
    self.leveBgImg = img;
    UILabel *lab = [UILabel newLabByColor:kColor(0xFFFDEA) font:kGlobelMediumFont(7)];
    self.teamNameLab = lab;
    lab.text = @"粉丝铭牌";
    UILabel *lab2 = [UILabel newLabByColor:kColor(0x4C3A4C) font:kGlobelDINABoldFont(8)];
    self.leveLab = lab2;
    
    [self addSubview:img];
    [self addSubview:lab];
    [self addSubview:lab2];
    [img setImage:kIMAGEMake(kHMD("fansteam_level1"))];

    img.whc_Size(kScaleWidth(58), kScaleWidth(16)).whc_Center(0, 0);
    lab.whc_Center(0, 0);
    lab2.whc_RightSpaceEqualViewOffset(img, kScaleWidth(3.5)).whc_CenterY(0);
    self.whc_Size(kScaleWidth(58), kScaleWidth(16));
}

- (void)setGroupName:(NSString *)groupName{
    _groupName = groupName;
    self.teamNameLab.text = groupName;
}

- (void)userSetLevel:(NSString *)level{
    if (level.integerValue < 10) {
        self.leveLab.text = [NSString stringWithFormat:@" %@ ",level];
    }else{
        self.leveLab.text = level;
    }
    NSArray *levArr = [[QYCLA_UserDefaults qyFunc_getConfigModel].fans_group_privilege_level componentsSeparatedByString:@","];


    NSArray *colorAr = @[kColor(0x379446),kColor(0x0963D1),kColor(0xD04B02),kColor(0x981370),kColor(0x652BF0),kColor(0xC01610)];
    int str = 0;
    for (int i = 0; i<levArr.count; i++) {
        NSString *lev = levArr[i];
        if (level.integerValue < lev.integerValue) {
            str = i;
            break;
        }
    }
    self.leveLab.textColor = colorAr[str];
    NSString *strImg = kstrForMat(kHMD("fansteam_level"), @(str+1).stringValue);

    [self.leveBgImg setImage:kIMAGEMake(strImg)];
}

@end
