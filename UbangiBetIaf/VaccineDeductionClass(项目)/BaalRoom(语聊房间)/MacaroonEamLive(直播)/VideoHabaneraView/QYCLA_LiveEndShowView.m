
#import "QYCLA_LiveEndShowView.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import <ShareSDKExtension/ShareSDK+Extension.h>
#import "QYCLA_CustomButton.h"
#import "QYCLA_AvatarView.h"


#import "QYCLA_ShareManager.h"
#import "QYCLA_ShareBaseModel.h"

@interface LiveEndShareModel : NSObject
@property (nonatomic, assign) SSDKPlatformType qyParm_platform;
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) void (^qyParm_selectHandler)(void);
@end

@implementation LiveEndShareModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title imageName:(NSString *)imageName qyParm_selectHandler:(void (^)(void))qyParm_selectHandler {
    LiveEndShareModel *model = [[LiveEndShareModel alloc] init];
    model.imageName = imageName;
    model.title = title;
    model.qyParm_selectHandler = qyParm_selectHandler;
    model.qyParm_platform = SSDKPlatformTypeAny;
    return model;
}

@end

@interface QYCLA_LiveEndShowView()
@property(nonatomic, weak) UILabel *qyParm_titleLab;
@property(nonatomic, weak) UILabel *qyParm_timeLab;

@property (nonatomic, weak) QYCLA_AvatarView *qyParm_hostIconView;

@property(nonatomic, weak) UILabel *qyParm_nameLab;

@property(nonatomic, weak) UILabel *qyParm_dotLab;
@property(nonatomic, weak) UILabel *qyParm_listenLab;
@property(nonatomic, weak) UILabel *qyParm_addfansLab;


@property (nonatomic, strong) NSArray *qyParm_modelArray;

@property (nonatomic, weak) UIView *qyParm_codeView;

@property (nonatomic, strong) UIImage *qyParm_imgView;




@property (nonatomic, weak) UIView *qyParm_bgView;

@end

@implementation QYCLA_LiveEndShowView

- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}

- (void)setDataModel:(YZELiveDetailModel *)dataModel{
    _dataModel = dataModel;
    
    self.qyParm_titleLab.text = @"直播已结束";
    NSInteger dur =  [dataModel.live_duration integerValue];
    NSInteger hour = dur / 3600;
    NSInteger minute = dur / 60  % 60;

    NSString *qyParm_str = kstrForMat(@(minute).stringValue, @"分钟");
    if (hour > 0) {
        qyParm_str = kstrForMat(kstrForMat(@(hour).stringValue, @"小时"), qyParm_str);
    }
    self.qyParm_timeLab.text = qyParm_str;
    self.qyParm_nameLab.text = dataModel.room_owner_info.user_nickname;
    [self.qyParm_dotLab setAttributedText:[self returnAttr:dataModel.live_room_total_coin :@"总流水"]];
    [self.qyParm_listenLab setAttributedText:[self returnAttr:dataModel.live_room_total_enter_user_number :@"累计收听"]];
    [self.qyParm_addfansLab setAttributedText:[self returnAttr:dataModel.live_room_new_fans_number:@"新增粉丝"]];

    QYCLA_UserModel *user = [QYCLA_UserDefaults qyFunc_getUserModel];
    [self.qyParm_hostIconView qyFunc_setViewDataWithAvatarUrl:user.user_avatar decorationUrl:user.user_avatar_frame WithSvgaUrl:user.user_avatar_frame_svga];
    
}


- (NSAttributedString *)returnAttr:(NSString *)top :(NSString *)up{
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:top color:kTitleColor222 font:kGlobelMediumFont(16)];
    [attr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(@"\n", up) color:kTitleColor666 font:kGlobelRegularFont(10)]];




    attr.yy_alignment = NSTextAlignmentCenter;
    return attr;
}


- (void)setupView {
    
    UIImageView *qyParm_bgImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_share_img_pop"))];

    [self addSubview:qyParm_bgImg];
    qyParm_bgImg.whc_Center(0, 0).whc_Size(kScaleWidth(323), kScaleWidth(382));
    qyParm_bgImg.tag = 12123;
    qyParm_bgImg.hidden = true;
    
    UIView *contentView = [UIView new];
    self.qyParm_bgView = contentView;
    contentView.backgroundColor = [UIColor whiteColor];
    [self addSubview:contentView];
    contentView.whc_Size(kScaleWidth(277), kScaleWidth(370)).whc_Center(0, 0);
    
    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor222;
    lab.font = kGlobelRegularFont(16);
    [contentView addSubview:lab];
    
    
    UIButton *but = [UIButton new];
    but.tag =9999;
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("navigationbar_close")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:but];
    but.whc_RightSpace(14).whc_TopSpace(14).whc_Size(18, 18);
    
    
    UILabel *lab2= [UILabel new];
    lab2.textColor = kTitleColor999;
    lab2.font = kGlobelRegularFont(12);
    [contentView addSubview:lab2];
    self.qyParm_titleLab = lab;
    self.qyParm_timeLab = lab2;

    
    
    QYCLA_AvatarView *qyParm_hostImageView = [[QYCLA_AvatarView alloc] init];
    [contentView addSubview:qyParm_hostImageView];
    self.qyParm_hostIconView = qyParm_hostImageView;

    
    
    
    UILabel *lab3= [UILabel new];
    lab3.textColor = kTitleColor222;
    lab3.font = kGlobelRegularFont(12);
    [contentView addSubview:lab3];
    self.qyParm_nameLab = lab3;

    
    UILabel *lab4= [UILabel new];
    lab4.numberOfLines = 0;
    self.qyParm_dotLab = lab4;
    [contentView addSubview:lab4];
    UILabel *lab5= [UILabel new];
    lab5.numberOfLines = 0;
    self.qyParm_listenLab = lab5;
    [contentView addSubview:lab5];
    UILabel *lab6= [UILabel new];
    lab6.numberOfLines = 0;
    self.qyParm_addfansLab = lab6;
    [contentView addSubview:lab6];

    UILabel *lab7= [UILabel new];
    lab7.backgroundColor = kColor(0xEDEDED);
    [contentView addSubview:lab7];
    
    UILabel *lab8= [UILabel new];
    lab8.text = @" 分享好友 ";
    lab8.backgroundColor = [UIColor whiteColor];
    lab8.textColor = kTitleColor666;
    lab8.font = kGlobelRegularFont(12);
    [contentView addSubview:lab8];
    
    lab.whc_CenterX(0).whc_TopSpace(kMargin16);
    lab2.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(15), lab);

    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    CGFloat hostImageViewW = kScaleWidth(60);
    
    
    qyParm_hostImageView.whc_Size(hostImageViewW *scale, hostImageViewW*scale).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(16), lab2);
    
    
    lab3.whc_CenterX(0).whc_TopSpaceToView(5, qyParm_hostImageView);
    
    CGFloat w = kScaleWidth(277/3);
    lab5.whc_TopSpaceToView(kScaleWidth(10), lab3).whc_CenterX(0).whc_Size(w, kScaleWidth(40));
    lab4.whc_SizeEqualView(lab5).whc_RightSpaceToView(0, lab5).whc_CenterYToView(0, lab5);
    lab6.whc_SizeEqualView(lab5).whc_CenterYToView(0, lab5).whc_LeftSpaceToView(0, lab5);
    
    
    lab7.whc_TopSpaceToView(kScaleWidth(30), lab4).whc_CenterX(0).whc_Size(29+29+62, 1);
    lab8.whc_CenterX(0).whc_CenterYToView(0, lab7);
    
    
    UIView *bottomView = [UIView new];
    [contentView addSubview:bottomView];
    bottomView.whc_Height(kScaleWidth(0.1)).whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(3, lab8);//whc_Height(kScaleWidth(90))
    if (self.qyParm_modelArray.count > 0) {
        for (LiveEndShareModel *model in self.qyParm_modelArray) {
            QYCLA_CustomButton *but = [QYCLA_CustomButton new];
            but.margin = 7;
            but.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
            [but setImage:[QYCLA_Image qyFunc_imageNamed:model.imageName] forState:UIControlStateNormal];
            but.titleLabel.font = kGlobelRegularFont(10);
            [but setTitleColor:kTitleColor222 forState:UIControlStateNormal];
            [but setTitle:model.title forState:UIControlStateNormal];
            but.tag = model.qyParm_platform;
            [but addTarget:self action:@selector(touchShare:) forControlEvents:UIControlEventTouchUpInside];
            [bottomView addSubview:but];
        }
        [bottomView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
        [bottomView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.equalTo(bottomView);
            make.centerY.equalTo(bottomView);
        }];
    }
    bottomView.tag = 12312312;

    UIView *bottomCodeView = [UIView new];
    bottomCodeView.backgroundColor = [UIColor whiteColor];
    [contentView addSubview:bottomCodeView];
    self.qyParm_codeView = bottomCodeView;
    bottomCodeView.whc_Width(29+29+62).whc_BottomSpaceEqualViewOffset(qyParm_bgImg, kScaleWidth(35)).whc_CenterX(0).whc_TopSpaceEqualView(lab8);

    UIView *boderView = [UIView new];
    [bottomCodeView addSubview:boderView];
    kCornerViewBorderRadius(boderView, 2, 1, kThemeColor);
    boderView.whc_Size(kScaleWidth(65), kScaleWidth(65)).whc_Center(0, -20);

    UIImageView *qrimg = [UIImageView new];
    qrimg.tag = 555;
    [bottomCodeView addSubview:qrimg];
    UILabel *qrlab = [UILabel new];
    qrlab.textColor = kTitleColor999;
    qrlab.font = kGlobelRegularFont(10);
    qrlab.text = [NSString stringWithFormat:@"扫码下载%@APP",kPRODUCTNAME];
    [bottomCodeView addSubview:qrlab];
    qrimg.whc_CenterToView(CGPointZero, boderView).whc_Size(kScaleWidth(55), kScaleWidth(55));
    qrlab.whc_CenterX(0).whc_TopSpaceToView(14, qrimg);
    bottomCodeView.hidden = true;
    
    
    kCornerViewBorderRadius(contentView, 12, 0, [UIColor clearColor]);

    //屏蔽分享
    lab7.hidden = YES;
    lab8.hidden = YES;
    bottomView.hidden = YES;
    
}

- (void)setQyParm_shareUrl:(NSString *)qyParm_shareUrl{
    _qyParm_shareUrl = qyParm_shareUrl;
    UIImageView *qyParm_img = [self.qyParm_codeView viewWithTag:555];
    [qyParm_img setImage:[QYCLA_YZEGlobalTool qyFunc_createQrCodeImageWithUrl:qyParm_shareUrl withSize:kScaleWidth(55)]];
}

- (void)close {
    [LEEAlert closeWithCompletionBlock:^{
    }];
}


- (void)touchShare:(UIButton *)sender {
    
    [self viewWithTag:12123].hidden = false;
    [self viewWithTag:12312312].hidden = true;
    [self viewWithTag:9999].hidden = true;
    self.qyParm_codeView.hidden = false;
    self.qyParm_titleLab.hidden = true;
    self.qyParm_timeLab.textColor = kThemeColor;
    self.qyParm_bgView.backgroundColor = [UIColor clearColor];
    [self host];
    QYCLA_ShareBaseModel *model = [QYCLA_ShareBaseModel new];
    model.image = self.qyParm_imgView;
    MJWeakSelf;
    [QYCLA_ShareManager qyFunc_shareToThirdWithModel:model qyParm_platform:sender.tag qySucHandler:^(SSDKPlatformType qyParm_platform) {
    }];
    [weakSelf close];
}


- (NSArray *)qyParm_modelArray {
    
    if (!_qyParm_modelArray) {
        kWeakObj(self);
        NSMutableArray *temple = [NSMutableArray array];
//        if ([ShareSDK isClientInstalled:SSDKPlatformTypeWechat]) {
//            LiveEndShareModel *shareWechat = [LiveEndShareModel qyFunc_modelWithTitle:@"微信好友" imageName:@"share_platform_wechat" qyParm_selectHandler:^{
//            }];
//            shareWechat.qyParm_platform = SSDKPlatformTypeWechat;
//            [temple addObject:shareWechat];
//            LiveEndShareModel *shareTimeline = [LiveEndShareModel qyFunc_modelWithTitle:@"朋友圈" imageName:@"share_platform_timeline" qyParm_selectHandler:^{
//            }];
//            shareTimeline.qyParm_platform = SSDKPlatformSubTypeWechatTimeline;
//            [temple addObject:shareTimeline];
//        }
//        if ([ShareSDK isClientInstalled:SSDKPlatformTypeQQ]) {
//            LiveEndShareModel *shareqq = [LiveEndShareModel qyFunc_modelWithTitle:@"QQ" imageName:kHMD("share_platform_qq") qyParm_selectHandler:^{
//
//            }];
//            shareqq.qyParm_platform = SSDKPlatformTypeQQ;
//            if (temple.count > 0) {
//                [temple insertObject:shareqq atIndex:2];
//            } else {
//                [temple addObject:shareqq];
//            }
//        }
        _qyParm_modelArray = [temple copy];
    }
    return _qyParm_modelArray;
}



- (void)host {
    UIGraphicsBeginImageContextWithOptions(self.bounds.size , NO, 0.0);
    [self.layer renderInContext:UIGraphicsGetCurrentContext()];
    self.qyParm_imgView = UIGraphicsGetImageFromCurrentImageContext();
}
@end
