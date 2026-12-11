
#import "QYCLA_WQWHomeDoughnutColletionCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "QYCLA_MessageBaseController.h"

@interface QYCLA_WQWHomeDoughnutColletionCell()
@property (strong, nonatomic) UIImageView *qyParm_bgImgView;

@property (strong, nonatomic) QYCLA_BUserImageView *qyParm_iconImgView;
@property (strong, nonatomic) UILabel *titleLabel;


@property (strong, nonatomic) UILabel *qyParm_subLab;

@end
    
    
@implementation QYCLA_WQWHomeDoughnutColletionCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    SVGAPlayer *qyParm_amplitudeView = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
    [self.contentView addSubview:qyParm_amplitudeView];

    
    SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
    QYCLA_BUserImageView *amplitudeView2 = [[QYCLA_BUserImageView alloc] init];
    amplitudeView2.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:amplitudeView2];
    self.qyParm_iconImgView = amplitudeView2;
    amplitudeView2.whc_Size(kScaleWidth(50), kScaleWidth(48)).whc_CenterX(0).whc_TopSpace(kScaleWidth(12));
    
    qyParm_amplitudeView.whc_Size(kScaleWidth(72), kScaleWidth(72)).whc_CenterToView(CGPointZero, amplitudeView2);

    
    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor222;
    lab.font = kGlobelMediumFont(12);
    lab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:lab];
    lab.whc_CenterX(0).whc_TopSpaceToView(0, qyParm_amplitudeView).whc_LeftSpace(0).whc_RightSpace(0);

    UILabel *lab2 = [UILabel new];
    lab2.textColor = [UIColor whiteColor];
    lab2.font = kGlobelRegularFont(8);
    lab2.backgroundColor = kRedColor;
    lab2.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:lab2];
    lab2.whc_Size(kScaleWidth(34), kScaleWidth(13)).whc_CenterX(0).whc_BottomSpaceEqualViewOffset(amplitudeView2, kScaleWidth(0));
    
    kCornerViewBorderRadius(lab2, kScaleWidth(6.5), 0, [UIColor clearColor]);
    
    self.titleLabel = lab;

    lab2.text = @"热聊中";
    self.qyParm_subLab = lab2;
}

- (void)setModel:(QYCLA_HomeCategoryModel *)model{
    self.titleLabel.text = model.user_nickname;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.user_avatar];
}

- (void)setModel2:(MsgTopRoomModel *)model{
    
    self.titleLabel.text = model.user_nickname;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.user_avatar];
    NSString *str = @"关注";
    if ([model.category isEqualToString:kHMD("visited")]) {

        str = @"足迹";
    }else if ([model.category isEqualToString:kHMD("recommend")]){

        str = @"推荐";
    }
    [self.qyParm_subLab setText:str];
}


- (void)layoutSubviews{
    [super layoutSubviews];
        [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(25)];
}

@end
