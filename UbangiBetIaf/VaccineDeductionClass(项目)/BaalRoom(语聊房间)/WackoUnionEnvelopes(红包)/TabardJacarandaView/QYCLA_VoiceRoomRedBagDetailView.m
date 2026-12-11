
#import "QYCLA_VoiceRoomRedBagDetailView.h"
#import "WHC_AutoLayout.h"
#import "LEEAlert.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_ProgressCircleView.h"
#import "QYCLA_XZTimeCountdown.h"
#import "QYCLA_VoiceRoomMessageChatModel.h"
#import "QYCLA_RoomRedBagModel.h"

@interface QYCLA_VoiceRoomRedBagDetailView()

@property (nonatomic, weak) QYCLA_ProgressCircleView *qyParm_circleView;

@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_userImgView;
@property (nonatomic, strong) UILabel *qyParm_userNameLab;
@property (nonatomic, strong) UILabel *qyParm_redNameLab;
@property (nonatomic, strong) UILabel *qyParm_redCoinLab;


@property (nonatomic, strong) UIButton *qyParm_openButton;
@property (nonatomic, strong) QYCLA_CustomButton *qyParm_balanceButton;

@property (nonatomic, copy) NSString *qyParm_requestId;

@property (nonatomic, copy) RedBagDetailOpenBlock qyParm_openBlock;
@property (nonatomic, copy) RedBagDetailOpenSuccessBlock qyParm_openSuccessBlock;

@property (nonatomic, strong) QYCLA_VoiceRoomMessageChatLayout *layout;

@property (nonatomic, strong) UIButton *qyParm_rechgeBtn;
@end

@implementation QYCLA_VoiceRoomRedBagDetailView

- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}

- (void)setupView {


    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_open")]];

    UIButton *but = [UIButton new];
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rule_canle")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_img];
    [self addSubview:but];
    but.whc_BottomSpace(5).whc_CenterX(0);
    qyParm_img.whc_BottomSpace(40).whc_CenterX(0);
    
    
    self.qyParm_bgImgView = qyParm_img;
    
    UIColor *textC = kColor(0xFFDAB1);
    
    QYCLA_BUserImageView *userimg = [[QYCLA_BUserImageView alloc]init];
    userimg.contentMode = UIViewContentModeScaleAspectFill;

    userimg.layer.masksToBounds = true;
    userimg.layer.cornerRadius = 22;
    [self addSubview:userimg];
    userimg.whc_TopSpaceEqualViewOffset(qyParm_img, 30).whc_CenterX(0).whc_Size(44, 44);
    self.qyParm_userImgView = userimg;
    
    UILabel *redLab = [UILabel new];
    redLab.font = kGlobelRegularFont(14);
    redLab.textColor = textC;
    redLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:redLab];
    redLab.whc_TopSpaceToView(8, userimg).whc_Width(220).whc_CenterX(0);
    self.qyParm_userNameLab = redLab;
    
    UILabel *qyParm_redCoinLab = [UILabel new];
    qyParm_redCoinLab.font = kGlobelMediumFont(16);
    qyParm_redCoinLab.textColor = textC;
    qyParm_redCoinLab.numberOfLines = 0;
    qyParm_redCoinLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_redCoinLab];
    qyParm_redCoinLab.whc_TopSpaceToView(8, redLab).whc_CenterX(0).whc_WidthEqualView(redLab);
    self.qyParm_redCoinLab = qyParm_redCoinLab;

    UIButton *qyParm_openBtn = [UIButton new];
    [qyParm_openBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_open_icon")] forState:UIControlStateNormal];

    [qyParm_openBtn addTarget:self action:@selector(openRedBag) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_openBtn];
    qyParm_openBtn.whc_BottomSpaceEqualViewOffset(qyParm_img, 100).whc_CenterX(0).whc_Size(100, 100);
    self.qyParm_openButton = qyParm_openBtn;
    
    UILabel *qyParm_redNameLab = [UILabel new];
    qyParm_redNameLab.font = kGlobelMediumFont(16);
    qyParm_redNameLab.textColor = textC;
    qyParm_redNameLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_redNameLab];
    qyParm_redNameLab.whc_TopSpaceToView(8, qyParm_openBtn).whc_CenterX(0).whc_WidthEqualView(redLab);
    self.qyParm_redNameLab = qyParm_redNameLab;

    QYCLA_CustomButton *qyParm_rechgeBtn = [QYCLA_CustomButton new];
    [qyParm_rechgeBtn setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rechge_icon_right")] forState:UIControlStateNormal];

    [qyParm_rechgeBtn setTitle:@"查看领取详情" forState:UIControlStateNormal];
    [qyParm_rechgeBtn setTitleColor:textC forState:UIControlStateNormal];
    [qyParm_rechgeBtn.titleLabel setFont:kGlobelRegularFont(10)];
    qyParm_rechgeBtn.qyParm_customType = YZEGradientTypeLeftToRight;
    qyParm_rechgeBtn.margin = 3;
    [qyParm_rechgeBtn addTarget:self action:@selector(pushDetail) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_rechgeBtn];
    qyParm_rechgeBtn.whc_TopSpaceToView(14, qyParm_redNameLab).whc_CenterX(0);
    qyParm_rechgeBtn.hidden = true;
    self.qyParm_rechgeBtn = qyParm_rechgeBtn;

}




- (void)openRedBag {
    kWeakObj(self)
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/redenvelopet/takeRedEnvelope") pamameters:@{@"t_id":self.qyParm_requestId} qySucHandler:^(id  _Nonnull responseObject) {

        self.qyParm_openButton.hidden = true;
        self.qyParm_rechgeBtn.hidden = false;
        kStrongObj(self)
        NSDictionary *data = [responseObject objectForKey:@"d"];
        YZERoomRedBagTakeModel *model = [YZERoomRedBagTakeModel yy_modelWithJSON:[data yy_modelToJSONString]];
        
        if (model == nil) {
            model = [[YZERoomRedBagTakeModel alloc] init];
            model.redBagState = YZERoomRedBagOver;
        }
        
        //        YZERoomRedBagExpires = 1,
        //        YZERoomRedBagOver,
        //        YZERoomRedBagNoraml,
        //        YZERoomRedBagReturn,
        //        YZERoomRedBagNotHaveAuth,
        //        YZERoomRedBagRepeatGet,
        switch (model.redBagState) {
            case YZERoomRedBagNoraml:{
                self.qyParm_userNameLab.textColor = kColor(0xC79F5A);
                [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_opened")]];
                [self.qyParm_redCoinLab setAttributedText:[self returnShowAttr:model.money str2:kCoinName]];
            }
                break;
            case YZERoomRedBagRepeatGet:{
                [self.qyParm_redCoinLab setText:kstrForMat(
                                                           @"\n\n", model.fall_msg)];
                [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_cant_open")]];
            }
                break;
            case YZERoomRedBagOver:{
                self.qyParm_userNameLab.textColor = kColor(0xC79F5A);
                [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_opened")]];
                [self.qyParm_redCoinLab setAttributedText:[self returnShowAttr:@"手慢了\n" str2:@"红包被抢光了" mediunFont:24]];
            }
                break;
            default:{
                self.qyParm_redNameLab.hidden = true;
                self.qyParm_openButton.hidden = true;
                self.qyParm_rechgeBtn.hidden = true;
                [self.qyParm_redCoinLab setText:kstrForMat(
                                                           @"\n\n", model.fall_msg)];
                [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_cant_open")]];
            }
                break;
        }
        if (self.qyParm_openBlock) {
            self.qyParm_openBlock(self.layout, model.redBagState,model.fall_msg);
        }
        [UIView beginAnimations:kHMD("doflip") context:nil];

        [UIView setAnimationDuration:0.7];
        [UIView setAnimationCurve:UIViewAnimationCurveEaseInOut];
        [UIView setAnimationDelegate:self.qyParm_openButton];
        [UIView setAnimationTransition:UIViewAnimationTransitionFlipFromLeft  forView:self cache:YES];
        [UIView commitAnimations];
        if (self.qyParm_openSuccessBlock) {
            NSDictionary *qyParm_dict = [data objectForKey:kHMD("next_red_envelope")];

            if (qyParm_dict.allKeys > 0) {
                NSInteger dataCount = model.dataCount;
                YZEVoiceRoomBaseRedEnvelopeDetailModel *model = [YZEVoiceRoomBaseRedEnvelopeDetailModel yy_modelWithJSON:[qyParm_dict yy_modelToJSONString]];
                model.dataCount = dataCount;
                self.qyParm_openSuccessBlock(model);
            }else{
                self.qyParm_openSuccessBlock(nil);
            }
        }
    }otherCodeHandler:^(id  _Nonnull responseObject) {
        [self close];
    } qyFiaHandler:^(NSError * _Nonnull error)  {
        [self close];
    } qyParm_endRefresh:^{
    } showLoading:true];
    
    return;
    
    [self.qyParm_redCoinLab setText:@"\n\n该红包已于2020.11.22 15:22过期"];
    [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_cant_open")]];


    self.qyParm_redNameLab.hidden = true;
    self.qyParm_openButton.hidden = true;
    self.qyParm_rechgeBtn.hidden = true;
}


- (void)setModel:(QYCLA_VoiceRoomMessageChatLayout *)layout withBlock:(RedBagDetailOpenBlock)block{
    if (block) {
        self.qyParm_openBlock = block;
    }
    self.layout = layout;
    self.qyParm_requestId = ((QYCLA_VoiceRoomMessageChatModel *)self.layout.model).t_id;

    QYCLA_VoiceRoomMessageChatModel *model = (QYCLA_VoiceRoomMessageChatModel *)layout.model;
    self.qyParm_userNameLab.text = kstrForMat(model.fUser.user_nickname, @"的红包");
    self.qyParm_redNameLab.text = model.content;
    [self.qyParm_userImgView qyFunc_setImageWithUrl:model.fUser.user_avatar];
    
    if (model.fall_msg.isNotBlank) {
        self.qyParm_redNameLab.hidden = true;
        self.qyParm_openButton.hidden = true;
        self.qyParm_rechgeBtn.hidden = true;
        [self.qyParm_redCoinLab setText:kstrForMat(
                                                   @"\n\n", model.fall_msg)];


        [self.qyParm_bgImgView setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_red_bag_cant_open")]];

    }
}

- (void)setTimeModel:(YZEVoiceRoomBaseRedEnvelopeModel *)model withBlock:(RedBagDetailOpenSuccessBlock)block{
    if (block) {
        self.qyParm_openSuccessBlock = block;
    }
    self.qyParm_requestId = model.data.t_id;
    self.qyParm_userNameLab.text = kstrForMat(model.data.user_nickname, @"的红包");
    self.qyParm_redNameLab.text = model.data.content;
    [self.qyParm_userImgView qyFunc_setImageWithUrl:model.data.user_avatar];
    if (model.data.duraiont_time.integerValue > 0) {
        self.qyParm_openButton.hidden = true;
        [self startTime:model.data.duraiont_time.integerValue];
    }
}

- (void)startTime:(NSInteger )time {
    UIColor *textC = kColor(0xFFDAB1);
    UILabel *qyParm_timeLab = [UILabel new];
    qyParm_timeLab.textColor = textC;
    qyParm_timeLab.font = kGlobelRegularFont(14);
    qyParm_timeLab.font = [UIFont fontWithName:@"Helvetica" size:14];

    qyParm_timeLab.numberOfLines = 2;
    qyParm_timeLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_timeLab];
    qyParm_timeLab.whc_CenterToView(CGPointZero, self.qyParm_openButton).whc_SizeEqualView(self.qyParm_openButton);
    qyParm_timeLab.layer.masksToBounds = true;
    qyParm_timeLab.layer.cornerRadius = 50;
    qyParm_timeLab.backgroundColor = kColor(0xFB3834);

    QYCLA_ProgressCircleView *qyParm_circleView = [[QYCLA_ProgressCircleView alloc] initWithFrame:CGRectZero];
    qyParm_circleView.userInteractionEnabled = NO;
    qyParm_circleView.needShowCenterLabel = NO;
    qyParm_circleView.lineCapStyle = kCGLineCapRound;
    qyParm_circleView.qyParm_arcUnfinishColor = kColor(0xE4312E);
    qyParm_circleView.qyParm_arcBackColor = [UIColor clearColor];
    qyParm_circleView.qyParm_baseColor = textC;
    qyParm_circleView.width = kScaleWidth(5);
    qyParm_circleView.qyParm_totalSecond = 180;
    qyParm_circleView.qyParm_isStartDisplay = YES;
    [self addSubview:qyParm_circleView];
    qyParm_circleView.whc_SizeEqualView(self.qyParm_openButton).whc_CenterToView(CGPointZero, self.qyParm_openButton);
    self.qyParm_circleView = qyParm_circleView;
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime]StarTime:time qyParm_timeCallBack:^(NSString * _Nonnull time, NSInteger second) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.qyParm_circleView.second = second;
            qyParm_timeLab.text = kstrForMat(time, @"\n可抢");
            if (second == 0) {
                self.qyParm_circleView.hidden = true;
                qyParm_timeLab.hidden = true;
                self.qyParm_openButton.hidden = false;
            }
        });
    }];
}


- (void)pushDetail {
    [LEEAlert closeWithCompletionBlock:^{
        [QYCLA_MGJRouter openURL:qyParm_MCORoomViewTouchRedBagRouter withUserInfo:@{@"t_id":self.qyParm_requestId} completion:nil];

    }];
}


- (void)close {
    [LEEAlert closeWithCompletionBlock:nil];
}

- (void)qyFunc_dellocView {
    [[QYCLA_XZTimeCountdown qyFunc_sharedTime] stop];
}

- (NSAttributedString *)returnShowAttr:(NSString *)qyParm_str str2:(NSString *)str2{
    return [self returnShowAttr:qyParm_str str2:str2 mediunFont:48];
}
- (NSAttributedString *)returnShowAttr:(NSString *)qyParm_str str2:(NSString *)str2 mediunFont:(NSInteger)fontsize{
    NSString *str3 = [NSString stringWithFormat:@"%@%@",qyParm_str,str2];
    NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:str3 color:kColor(0xC79F5A) font:kGlobelRegularFont(14)];
    [attr yy_setFont:kGlobelMediumFont(fontsize) range:[str3 rangeOfString:qyParm_str]];
    return attr;
}

- (void)dealloc{
    kLog(@"销毁");
}
@end
