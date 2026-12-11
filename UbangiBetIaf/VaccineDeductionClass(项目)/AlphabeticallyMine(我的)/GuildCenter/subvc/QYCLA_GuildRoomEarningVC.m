
#import "QYCLA_GuildRoomEarningVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildBaseModel.h"

@interface QYCLA_GuildRoomEarningVC ()<UIScrollViewDelegate>

@property(nonatomic, weak) UIImageView *guildImg1;
@property(nonatomic, weak) SDAnimatedImageView *guildImg;
@property(nonatomic, weak) UILabel *guildLab;
@property(nonatomic, weak) UILabel *guildIDLab;

@property(nonatomic, weak) UILabel *leftPiceLab;
@property(nonatomic, weak) UILabel *rightPiceLab;

@property(nonatomic, weak) UILabel *leftCattleLab;
@property(nonatomic, weak) UILabel *rightCattleLab;

@property(nonatomic, weak) UIView *botView;

@property(nonatomic, weak) UIScrollView *scrView;
@end

@implementation QYCLA_GuildRoomEarningVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kWhiteColor;
    self.gk_navTitle = @"公会房间流水";

    [self setupUI];
    [self getData];
    [self.guildImg qyFunc_setImageWithUrl:self.model.room_cover completion:^(UIImage * _Nonnull image) {
        [self.guildImg1 setImage:[image sd_blurredImageWithRadius:20]];
    }];
    self.guildLab.text = self.model.room_name;
    self.guildIDLab.text = self.model.room_number;
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_organizationRoomInfo:self.model.room_id qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_GuildRoomEarningModel *model = [QYCLA_GuildRoomEarningModel yy_modelWithDictionary:responseObject];
        weakSelf.leftPiceLab.text = model.room_week_coin;
        weakSelf.rightPiceLab.text = model.room_last_week_coin;
        weakSelf.leftCattleLab.text = [NSString isBlankString:model.cattle_week_coin] ? @"0" : model.cattle_week_coin;
        weakSelf.rightCattleLab.text = [NSString isBlankString:model.cattle_last_week_coin] ? @"0" : model.cattle_last_week_coin;
        
        dispatch_async(dispatch_get_main_queue(), ^{
            CGFloat top = 12;
            for (NSDictionary *dic in model.room_days_coin_list) {
                UILabel *lab1 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
                lab1.text = [NSString stringWithFormat:@"%@",dic[@"stat_date"]];
                
                UILabel *lab12 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
                lab12.text = [NSString stringWithFormat:@"%@",dic[@"stat_coin"]];
                
                [self.botView addSubview:lab1];
                [self.botView addSubview:lab12];
                
                lab1.whc_TopSpace(top).whc_LeftSpace(20).whc_Height(40);
                lab12.whc_CenterYToView(0, lab1).whc_RightSpace(20).whc_Height(40);
                
                top += 40;
            }
            self.botView.whc_Height(top + 12);
            self.scrView.contentSize = CGSizeMake(kWidth, kScaleWidth(365) + top);
        });
    }];
    
  
}



- (void)setupUI {
    
    UIScrollView *scrView = [UIScrollView new];
    scrView.delegate = self;
    [self.view addSubview:scrView];
    [scrView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];
    self.scrView = scrView;
    
    
    UIImageView *bgimg = [UIImageView new];
    
    UIView *headImg = [UIView new];
    headImg.layer.cornerRadius = kScaleWidth(18);
    headImg.backgroundColor = kBackgroundColor;

    SDAnimatedImageView *guildImg = [SDAnimatedImageView new];
    kCornerViewBorderRadius(guildImg, 6, 1, kWhiteColor);

    

    UILabel *guildLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(18)];

    UILabel *idlab1 = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.8] font:kGlobelRegularFont(10)];
    idlab1.textAlignment = NSTextAlignmentCenter;
    idlab1.text = @"房间ID";
    idlab1.layer.cornerRadius = kScaleWidth(8);
    idlab1.layer.borderColor = [kWhiteColor colorWithAlphaComponent:0.8].CGColor;
    idlab1.layer.borderWidth = 0.5;
    
    UILabel *idlab12 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(14)];
    
    
    UIView *leftView = [UIView new];
    leftView.backgroundColor = kWhiteColor;
    leftView.layer.cornerRadius = 12;
    
    UIImageView *leftImg = [UIImageView qyFunc_markImageByName:kHMD("guild_rm_b")];

    [leftView addSubview:leftImg];
    
    UILabel *leftLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    leftLab.text = @"本周流水";
    [leftView addSubview:leftLab];
    
    UILabel *leftLab00 = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
    leftLab00.text = @"0";

    [leftView addSubview:leftLab00];
    self.leftPiceLab = leftLab00;
    leftImg.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    leftLab.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(48));
    leftLab00.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(69));
    
    UIView *leftView2 = [UIView new];
    leftView2.backgroundColor = kWhiteColor;
    leftView2.layer.cornerRadius = 12;
    
    UIImageView *leftImg2 = [UIImageView qyFunc_markImageByName:kHMD("guild_rm_s")];

    [leftView2 addSubview:leftImg2];
    
    UILabel *leftLab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    leftLab2.text = @"上周流水";
    [leftView2 addSubview:leftLab2];
    
    UILabel *leftLab22 = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
    leftLab22.text = @"0";

    [leftView2 addSubview:leftLab22];
    self.rightPiceLab = leftLab22;
    leftImg2.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    leftLab2.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(48));
    leftLab22.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(69));

    
//    UIView *leftView3 = [UIView new];
//    leftView3.backgroundColor = kWhiteColor;
//    leftView3.layer.cornerRadius = 12;
//    
//    UIImageView *leftImg3 = [UIImageView qyFunc_markImageByName:kHMD("guild_cat_b")];
//
//    [leftView3 addSubview:leftImg3];
//    
//    UILabel *leftLab3 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
//    leftLab3.text = @"本周套索下单";
//    [leftView3 addSubview:leftLab3];
//    
//    UILabel *leftLab33 = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
//    leftLab33.text = @"0";
//
//    [leftView3 addSubview:leftLab33];
//    self.leftCattleLab = leftLab33;
//    leftImg3.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
//    leftLab3.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(48));
//    leftLab33.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(69));
//    
//    
//    UIView *leftView4 = [UIView new];
//    leftView4.backgroundColor = kWhiteColor;
//    leftView4.layer.cornerRadius = 12;
//    
//    UIImageView *leftImg4 = [UIImageView qyFunc_markImageByName:kHMD("guild_cat_s")];
//
//    [leftView4 addSubview:leftImg4];
//    
//    UILabel *leftLab4 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
//    leftLab4.text = @"上周套索下单";
//    [leftView4 addSubview:leftLab4];
//    
//    UILabel *leftLab44 = [UILabel newLabByColor:kTitleColor666 font:kGlobelDINABoldFont(24)];
//    leftLab44.text = @"0";
//
//    [leftView4 addSubview:leftLab44];
//    self.rightCattleLab = leftLab44;
//    leftImg4.whc_SizeWH(kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
//    leftLab4.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(48));
//    leftLab44.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(69));
//    
    
    UILabel *labbot = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    labbot.text = @"收益记录";
    
    UIView *botView = [UIView new];
    botView.layer.cornerRadius = 12;
    botView.layer.backgroundColor = kWhiteColor.CGColor;
    self.botView = botView;
    
    self.guildImg1 = bgimg;
    self.guildImg = guildImg;
    self.guildLab = guildLab;
    self.guildIDLab = idlab12;
    [scrView addSubview:bgimg];
    [scrView addSubview:guildImg];
    [scrView addSubview:guildLab];
    [scrView addSubview:idlab1];
    [scrView addSubview:idlab12];
    [scrView addSubview:headImg];

    [scrView addSubview:leftView];
    [scrView addSubview:leftView2];
//    [scrView addSubview:leftView3];
//    [scrView addSubview:leftView4];
    [scrView addSubview:labbot];
    [scrView addSubview:botView];

    
    bgimg.whc_TopSpace(-kNavigationBarHeight).whc_LeftSpace(0).whc_Width(kWidth).whc_HeightWidthRatio(1);
    guildImg.whc_SizeWH(kScaleWidth(74)).whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(40));
    guildLab.whc_LeftSpaceToView(kMargin15, guildImg).whc_TopSpaceEqualViewOffset(guildImg, 8);
    idlab1.whc_Size(kScaleWidth(42), kMargin15).whc_LeftSpaceEqualView(guildLab).whc_BottomSpaceEqualViewOffset(guildImg, 9);
    idlab12.whc_CenterYToView(0, idlab1).whc_LeftSpaceToView(5, idlab1);
    
    headImg.whc_TopSpaceToView(kScaleWidth(24), guildImg).whc_LeftSpace(0).whc_Width(kWidth).whc_Height(40 *100);
    
    leftView.whc_LeftSpace(kMargin16).whc_TopSpaceEqualViewOffset(headImg, kMargin16).whc_Size(kScaleWidth(164), kScaleWidth(109));
    leftView2.whc_SizeEqualView(leftView).whc_LeftSpaceToView(kMargin15, leftView).whc_CenterYToView(0, leftView);
    
//    leftView3.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, leftView).whc_Size(kScaleWidth(164), kScaleWidth(109));
//    leftView4.whc_SizeEqualView(leftView3).whc_LeftSpaceToView(kMargin15, leftView3).whc_CenterYToView(0, leftView3);
//    labbot.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, leftView3).whc_Height(kScaleWidth(18));

    labbot.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, leftView).whc_Height(kScaleWidth(18));
    botView.whc_TopSpaceToView(9, labbot).whc_LeftSpace(kMargin16).whc_Width(kWidth-kMargin16*2).whc_Height(0);
}



@end
