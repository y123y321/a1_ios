
#import "QYCLA_CompanyCategoryCell.h"
#import "WHC_AutoLayout.h"
#import "WSkillHomeModel.h"

#import "QYCLA_VoiceRoomTool.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "SDCycleScrollView.h"

@interface QYCLA_CompanyCategoryCell()<SDCycleScrollViewDelegate>

@property (strong, nonatomic) SDCycleScrollView *qyParm_adView;

@property(nonatomic, strong) NSArray *qyParm_roomArray;


@property(nonatomic, strong) SVGAPlayer *qyParm_svgPlay;


@property(nonatomic, strong) UIImageView *qyParm_cerImgView;
@property(nonatomic, assign) NSInteger selecIndex;
@end

@implementation QYCLA_CompanyCategoryCell


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *img = [UIImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;
    img.clipsToBounds = true;
    [self.contentView addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];
    self.qyParm_bgImg = img;
    
    UILabel *lab = [UILabel new];
    self.qyParm_titleLab = lab;
    lab.font = kGlobelMediumFont(16);
    [self.contentView addSubview:lab];
    
    UILabel *lab2 = [UILabel new];
    self.qyParm_subTitleLab = lab2;
    lab2.font = kGlobelRegularFont(8);
    [self.contentView addSubview:lab2];
    lab2.numberOfLines = 0;
    lab.whc_LeftSpace(kScaleWidth(8)).whc_TopSpace(kScaleWidth(8));
    
    lab2.whc_LeftSpaceEqualView(lab).whc_TopSpaceToView(4, lab);
    
    self.qyParm_cerImgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("skill_cer"))];

    self.qyParm_cerImgView.hidden = true;
    [self.contentView addSubview:self.qyParm_cerImgView];
    
    [self.qyParm_cerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.equalTo(self.contentView);
    }];
    
    UIView *btoView = [UIView new];
    [self.contentView addSubview:btoView];
    self.botView = btoView;
    btoView.whc_TopSpace(kScaleWidth(80)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    btoView.hidden = true;
    UILabel *lab232 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    lab232.text = @"接单中";
    [btoView addSubview:lab232];
    lab232.whc_CenterY(0).whc_LeftSpace(8);
    UISwitch *qyParm_switchButton = [UISwitch new];
    qyParm_switchButton.onTintColor = kGreenColor;
    qyParm_switchButton.tintColor = kColor(0xf0f0f0);
    qyParm_switchButton.tag = 9999;
    [btoView addSubview:qyParm_switchButton];
    qyParm_switchButton.whc_RightSpace(8).whc_CenterY(0);
    qyParm_switchButton.transform = CGAffineTransformMakeScale(0.68, 0.64);
    
    SVGAPlayer *qyParm_amplitudeView = [[SVGAPlayer alloc]initWithFrame:CGRectZero];
    [self.contentView addSubview:qyParm_amplitudeView];

    self.qyParm_svgPlay = qyParm_amplitudeView;
    qyParm_amplitudeView.hidden = true;
    
    [self.contentView addSubview:self.qyParm_adView];
    self.qyParm_adView.whc_Size(floor(kScaleWidth(48)), kScaleWidth(48)).whc_BottomSpace(kScaleWidth(12)).whc_RightSpace(kScaleWidth(12));

    qyParm_amplitudeView.whc_Size(kScaleWidth(70), kScaleWidth(70)).whc_CenterToView(CGPointZero, self.qyParm_adView);

    
    [self.contentView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
}

- (SDCycleScrollView *)qyParm_adView {
    if (!_qyParm_adView) {
        SDCycleScrollView *qyParm_cycleView = [[SDCycleScrollView alloc] init];
        qyParm_cycleView.backgroundColor = [UIColor clearColor];
        qyParm_cycleView.showPageControl = FALSE;
        qyParm_cycleView.layer.masksToBounds = true;
        qyParm_cycleView.layer.cornerRadius = kScaleWidth(24);
        qyParm_cycleView.delegate = self;
        qyParm_cycleView.hidden = TRUE;
        _qyParm_adView = qyParm_cycleView;
    }
    return _qyParm_adView;
}


- (void)setModel:(WSkillHomeModel *)model :(BOOL)qyParm_bgImg{
    if (qyParm_bgImg) {
        [self.qyParm_bgImg qyFunc_setImageWithUrl:model.icon_v3];
    }else{
        [self.qyParm_bgImg qyFunc_setImageWithUrl:model.icon_v2];
    }
    
//    [self.qyParm_titleLab setText:model.title_name];
//    [self.qyParm_subTitleLab setText:[model.slogan stringByReplacingOccurrencesOfString:@"**" withString:@"\n"]];
//
//
//    if ([model.text_color isEqualToString:@"1"]) {
//        [self.qyParm_titleLab setTextColor:kTitleColor222];
//        [self.qyParm_subTitleLab setTextColor:kTitleColor222];
//    }else{
//        [self.qyParm_titleLab setTextColor:kWhiteColor];
//        [self.qyParm_subTitleLab setTextColor:kWhiteColor];
//    }
//    self.qyParm_bgColor = [UIColor colorWithHexString:model.skill_detail_bg_color];
//    self.contentView.backgroundColor = self.qyParm_bgColor;

    if (model.room_list&&model.room_list.count > 0) {
        self.qyParm_adView.hidden = false;

        NSMutableArray *urlArr = [NSMutableArray array];
        for (WSkillHomeRoomModel *model2 in model.room_list) {
            [urlArr addObject:model2.room_cover];
        }
        self.qyParm_roomArray = model.room_list;
        [self.qyParm_adView setImageURLStringsGroup:urlArr];
        
        SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
        MJWeakSelf

        [qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA16] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.qyParm_svgPlay.videoItem = videoItem;
            [weakSelf.qyParm_svgPlay startAnimation];
        } failureBlock:^(NSError * _Nonnull error) {
        }];
        self.qyParm_svgPlay.hidden = false;
    }else{
        self.qyParm_adView.hidden = true;
        self.qyParm_svgPlay.hidden = true;
    }
}

- (void)setModel2:(WSkillHomeCategoryModel *)model :(BOOL)qyParm_bgImg{
    if (qyParm_bgImg) {
        [self.qyParm_bgImg qyFunc_setImageWithUrl:model.skill_icon_v3];
    }else{
        [self.qyParm_bgImg qyFunc_setImageWithUrl:model.skill_icon_v2];
    }
    
//    [self.qyParm_titleLab setText:model.skill_name];
//    [self.qyParm_subTitleLab setText:[model.skill_slogan stringByReplacingOccurrencesOfString:@"**" withString:@"\n"]];
//
//
//
//    if ([model.skill_text_color isEqualToString:@"1"]) {
//        [self.qyParm_titleLab setTextColor:kTitleColor222];
//        [self.qyParm_subTitleLab setTextColor:kTitleColor222];
//    }else{
//        [self.qyParm_titleLab setTextColor:kWhiteColor];
//        [self.qyParm_subTitleLab setTextColor:kWhiteColor];
//    }
//    self.contentView.backgroundColor = [UIColor colorWithHexString:model.skill_detail_bg_color] ;

    self.qyParm_cerImgView.hidden = ![model.certification_flg isEqualToString:@"C"];



    
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index{
    self.selecIndex = index;
    [self clickRomm];
}
-(void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didScrollToIndex:(NSInteger)index{
    self.selecIndex = index;
}

- (void)clickRomm {
    [QYCLA_BuriedPointTool insertData:kHMD("home_recommended_rooms")];
    if (self.selecIndex >= self.qyParm_roomArray.count) {
        return;
    }
    WSkillHomeRoomModel *model2  = self.qyParm_roomArray[self.selecIndex];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model2.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}





- (void)layoutSubviews{
    [super layoutSubviews];

}


@end
