
#import "QYCLA_WQWRoomAllNoticeView.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "WHC_AutoLayout.h"
#import "SWEETGiftHeadLineModel.h"
#import "QYCLA_VoiceRoomTool.h"



@interface QYCLA_WQWRoomAllNoticeView ()
@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;
@property(nonatomic, weak) UILabel *qyParm_contentLab;

@property(nonatomic, strong) SWEETAllNoticeModel *model;
@end


@implementation QYCLA_WQWRoomAllNoticeView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.frame = CGRectMake(kScaleWidth(18), 0, kScaleWidth(284), kScaleWidth(53));
        
        self.layer.cornerRadius = kScaleWidth(6);
        self.layer.borderColor = kColor(0x00FFEB).CGColor;
        [self setupUI];
        self.userInteractionEnabled = true;
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchView)]];
        

    }
    return self;
}

- (void)setupUI {
    UIImageView *bgimg = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("allnotice_chbg")) qyFunc_defaultCapInsetsResizableImage]];

    [self addSubview:bgimg];
    [bgimg whc_AutoSize:0 top:0 right:0 bottom:0];
    bgimg.hidden = true;
    

    UIImageView *ysjImg = [UIImageView qyFunc_markImageByName:kHMD("allnotice_chysj")];

    [self addSubview:ysjImg];
    ysjImg.whc_Size(kScaleWidth(36), kScaleWidth(24)).whc_RightSpace(-kScaleWidth(8)).whc_TopSpace(-kScaleWidth(13));
    
    UIImageView *coinimg = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("allnotice_coinbg")) qyFunc_defaultCapInsetsResizableImage]];

    [self addSubview:coinimg];
    coinimg.hidden = true;
    ysjImg.hidden = true;
    coinimg.tag = 7777;
    ysjImg.tag = 7778;


    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self addSubview:userImg];
    self.qyParm_userImg = userImg;
    kCornerViewBorderRadius(userImg, kScaleWidth(9), 1, kWhiteColor);

    UIImageView *userBImg1 = [UIImageView qyFunc_markImageByName:kHMD("allnotice_chubg")];

    [self addSubview:userBImg1];
    UIImageView *userBImg2 = [UIImageView qyFunc_markImageByName:kHMD("allnotice_chubg")];

    [self addSubview:userBImg2];
    userBImg1.tag = 7779;
    userBImg2.tag = 7780;

    
    UILabel *nameLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(12)];
    self.qyParm_nameLab = nameLab;
    [self addSubview:nameLab];

    UIImageView *labImg = [UIImageView new];
    labImg.image = [kIMAGEMake(kHMD("allnotice_laba_w"))  imageChangeColor:kWhiteColor];

    [self addSubview:labImg];

    UILabel *nameLab2 = [UILabel newLabByColor:kColor(0x00FFEB) font:kGlobelMediumFont(12)];
    nameLab2.numberOfLines = 2;
    self.qyParm_contentLab = nameLab2;
    [self addSubview:nameLab2];

    
    UIView *bg1View = [UIView new];
    bg1View.backgroundColor = kRGBColor(0x00FFEB, 0.8);
    bg1View.layer.cornerRadius = kScaleWidth(7);
    [self addSubview:bg1View];
    bg1View.tag = 777888;
    
    UIImageView *imccoin = [[UIImageView alloc]initWithImage:kLitCoinImage];;
    [self addSubview:imccoin];
    UILabel *coinLab = [UILabel newLabByColor:kColor(0x4F4099)  font:kGlobelDINABoldFont(11)];
    self.qyParm_coinLab = coinLab;
    [self addSubview:coinLab];

    
    userImg.whc_TopSpace(kScaleWidth(8)).whc_LeftSpace(kScaleWidth(10)).whc_Size(kScaleWidth(18), kScaleWidth(18));
    nameLab.whc_LeftSpaceToView(kScaleWidth(4), userImg).whc_CenterYToView(0, userImg);
    labImg.whc_LeftSpaceToView(5, nameLab).whc_CenterYToView(0, nameLab);
    nameLab2.whc_TopSpaceToView(kScaleWidth(2), userImg).whc_LeftSpaceEqualView(nameLab).whc_RightSpace(kMargin16);

    userBImg1.whc_SizeWH(kScaleWidth(23)).whc_CenterToView(CGPointZero, userImg);
    userBImg2.whc_SizeWH(kScaleWidth(21)).whc_CenterToView(CGPointZero, userImg);

    
    
    coinLab.whc_RightSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(8)).whc_Height(kScaleWidth(14)).whc_WidthAuto();
    imccoin.whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_CenterYToView(0, coinLab).whc_RightSpaceToView(3, coinLab);
    bg1View.whc_HeightEqualView(coinLab).whc_CenterYToView(0, coinLab).whc_LeftSpaceEqualViewOffset(imccoin, -2).whc_RightSpaceEqualViewOffset(coinLab, -6);

    
    coinimg.whc_TopSpaceEqualViewOffset(coinLab, -kScaleWidth(2)).whc_BottomSpaceEqualViewOffset(coinLab, -kScaleWidth(2)).whc_LeftSpaceEqualViewOffset(bg1View, -2).whc_RightSpaceEqualViewOffset(bg1View, -2);

    [userBImg2.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimationByDuration:5] forKey:kHMD("key1")];

    [userBImg1.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimationByDuration:3] forKey:kHMD("key1")];

}

- (void)qyFunc_setDataModel:(SWEETAllNoticeModel *)model{
    if ([model.is_last_month_super_user isEqualToString:@"Y"]) {

        self.layer.borderWidth = 0;
        self.backgroundColor = [UIColor clearColor];
        self.subviews[0].hidden = [self viewWithTag:7777].hidden = [self viewWithTag:7778].hidden = [self viewWithTag:7779].hidden = [self viewWithTag:7780].hidden = false;
        [self viewWithTag:777888].backgroundColor = [UIColor clearColor];
        self.qyParm_coinLab.textColor = kTitleColor222;
        self.qyParm_nameLab.textColor = self.qyParm_contentLab.textColor = kColor(0xFFFF47) ;
        self.qyParm_userImg.layer.borderWidth = 0;
    }else{
        self.layer.borderWidth = 1;
        self.backgroundColor = kRGBColor(0x00FFEB, 0.2);
        self.subviews[0].hidden = [self viewWithTag:7777].hidden = [self viewWithTag:7778].hidden = [self viewWithTag:7779].hidden = [self viewWithTag:7780].hidden = true;
        self.qyParm_userImg.layer.borderWidth = 1;

        self.qyParm_nameLab.textColor = kWhiteColor;
        self.qyParm_contentLab.textColor = kColor(0x00FFEB);
        self.qyParm_coinLab.textColor = kColor(0x4F4099) ;
        self.qyParm_userImg.layer.borderWidth = 1;
        [self viewWithTag:777888].backgroundColor = kRGBColor(0x00FFEB, 0.8);
    }

    

    
    
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_nameLab.text = model.user_nickname;
    self.qyParm_contentLab.text = model.content;
    self.qyParm_coinLab.text = model.coin;
    
    CGSize size2 = [@"大多数" qyFunc_sizeWithFont:kGlobelMediumFont(12) maxW:kScaleWidth(235)];
    CGSize size1 = [model.content qyFunc_sizeWithFont:kGlobelMediumFont(12) maxW:kScaleWidth(235)];
    if (size1.height > size2.height+2) {
        self.height = kScaleWidth(70);
    }else{
        self.height = kScaleWidth(53);
    }
    
    self.model = model;
}

- (void)touchView {
    if (self.model) {
        SWEETAllNoticeModel *model = self.model;
        if (model.room_id.isNotBlank && ![model.room_id isEqualToString:@"0"] && ![model.room_id isEqualToString:self.qyParm_baseModel.room_id] && !(self.qyParm_baseModel.is_MyLive && [self.qyParm_baseModel.room_category isEqualToString:qyParm_MCORoomTagLive])) {

            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"-1" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

            }];
        }else{
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_id"] = self.model.user_id;

            parameters[kHMD("needBtn")] = @"N";

            [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];

        }
    }
}


- (void)setHidden:(BOOL)hidden{
    if (self.hidden != hidden) {
        [self qyParm_changeHeight:hidden?0:self.height];
    }
    [super setHidden:hidden];
}

- (void)qyParm_changeHeight:(CGFloat )height {
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("height")] = @(MIN(height, self.height)).stringValue;

    parameters[kHMD("block")] = ^(CGFloat y){
        [weakSelf setMj_y:y + 5];
    };
    [QYCLA_MGJRouter openURL:kHMD("qyParm_WQWAllNoticeViewChangeHeight") withUserInfo:[parameters copy] completion:nil];

}


@end
