
#import "WHomePageFansView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamModel.h"


@interface WHomePageFansView()
@property(nonatomic, strong) UILabel *countLab;
@property(nonatomic, strong) NSArray *imageArray;
@end

@implementation WHomePageFansView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *bgImg = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(9));
        corner.fillColor = kColor(0xFFF0EF);
    } size:CGSizeMake(kScaleWidth(343), kScaleWidth(52))]];
    [self addSubview:bgImg];
    bgImg.whc_CenterX(0).whc_TopSpace(0);
    
    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("homepage_fanscard")];

    [self addSubview:img];
    
    img.whc_LeftSpaceEqualView(bgImg).whc_CenterYToView(0, bgImg).whc_Size(kScaleWidth(85), kScaleWidth(52));
    

    UIImageView *rightbgy = [UIImageView qyFunc_markImageByName:kHMD("homepage_fans_right")];

    [self addSubview:rightbgy];
    rightbgy.whc_RightSpaceEqualViewOffset(bgImg, kMargin16).whc_CenterYToView(0, bgImg);
    
    UILabel *lab = [UILabel newLabByColor:kPinkColor font:kGlobelMediumFont(14)];
    [self addSubview:lab];
    lab.whc_RightSpaceToView(5, rightbgy).whc_CenterYToView(0, rightbgy);
    lab.text = @"0人";
    self.countLab = lab;
    
    NSMutableArray *arr = [NSMutableArray array];
    CGFloat right = kScaleWidth(8);
    for (int i = 0; i<3; i++) {
        UIImageView *img = [UIImageView new];
        img.layer.cornerRadius = kScaleWidth(16);
        img.layer.masksToBounds = true;
        [arr addObject:img];
        [self addSubview:img];
        img.whc_RightSpaceToView(right, lab).whc_CenterYToView(0, lab).whc_Size(kScaleWidth(32), kScaleWidth(32));
        right += kScaleWidth(36);
    }
    self.imageArray = arr;
}

- (void)fanstSetArray:(NSArray *)arr withCount:(NSInteger)count{
    self.countLab.text = kstrForMat(@(count).stringValue, @"人");
    for (int i = 0; i<arr.count; i++) {
        if (i > 2) {
            return;
        }
        WQWFansListModel *model = arr[i];
        UIImageView *img = self.imageArray[i];
        img.hidden = false;
        [img qyFunc_setImageWithUrl:model.user_avatar];
    }
}


@end
