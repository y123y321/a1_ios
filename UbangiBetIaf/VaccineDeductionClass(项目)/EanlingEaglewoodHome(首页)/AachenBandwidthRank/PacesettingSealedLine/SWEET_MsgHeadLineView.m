
#import "SWEET_MsgHeadLineView.h"
#import "WHC_AutoLayout.h"
#import "UIColor+NewTT_CLHex.h"
#import "QYCLA_PublicHotBaseModel.h"
#import "QYCLA_PublicHeadlineModel.h"
#import "SWEETGiftHeadLineModel.h"


@interface SWEET_MsgHeadLineView()
@property(nonatomic, weak) UIView *headLineView1;
@property (nonatomic, strong) UIImageView *qyParm_userIconImgView;
@property (nonatomic, strong) UIImageView *qyParm_userIconBgImgView;
@property (nonatomic, strong) UILabel *qyParm_contentLabel;

@property(nonatomic, weak) UIView *headLineView2;
@property (nonatomic, strong) UIImageView *qyParm_giftUserIconImgView;
@property (nonatomic, strong) UIImageView *qyParm_giftUserIconBgImgView;
@property (nonatomic, strong) UILabel *qyParm_giftContentLabel;

@property(nonatomic, assign) BOOL qyParm_canAnim;
@end

@implementation SWEET_MsgHeadLineView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.clipsToBounds = true;
        self.size = CGSizeMake(kWidth , kScaleWidth(54));
        [self setupView];
        [self qyFunc_getData];
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_publicHeadline:) name:qyParm_MCOPublicHotChatHeadlineNotification object:nil];
        
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_giftHeadline:) name:qyParm_MCOPublicHotGiftHeadlineNotification object:nil];
    }
    return self;
}

- (void)refreshTopLine:(QYCLA_PublicHeadlineModel *)model {
    if (model.user_id.isNotBlank && ![model.user_id isEqualToString:@"0"]) {



        [self.qyParm_userIconImgView qyFunc_setImageWithUrl:model.user_avatar];
        self.qyParm_userIconImgView.hidden = false;
        self.qyParm_userIconBgImgView.hidden = true;
    } else {
        self.qyParm_userIconBgImgView.hidden = false;
        self.qyParm_userIconImgView.hidden = true;
    }
    
    NSMutableAttributedString *basrString = [[NSMutableAttributedString alloc] initWithString:model.user_nickname.isNotBlank ? model.user_nickname : @"暂无头条"];
    basrString.yy_color = kTitleColor222;
    
    NSMutableAttributedString *tip2Stirng = [[NSMutableAttributedString alloc] initWithString:model.msg_content.isNotBlank ? model.msg_content : @"点击进入热聊大厅，看大家都在聊些什么~"];
    tip2Stirng.yy_color = kTitleColor999;
    
    [basrString yy_appendString:@"  "];




    [basrString appendAttributedString:tip2Stirng];
    self.qyParm_contentLabel.attributedText = basrString;
}

- (void)refreshGiftTopLine:(SWEETGiftHeadLineModel *)model {
    if (model.send_user_id.isNotBlank && ![model.send_user_id isEqualToString:@"0"]) {



        [self.qyParm_giftUserIconImgView qyFunc_setImageWithUrl:model.send_user_avatar];
        self.qyParm_giftUserIconImgView.hidden = false;
        self.qyParm_giftUserIconBgImgView.hidden = true;
    } else {
        self.qyParm_giftUserIconBgImgView.hidden = false;
        self.qyParm_giftUserIconImgView.hidden = true;
        
        NSMutableAttributedString *tip2Stirng = [[NSMutableAttributedString alloc] initWithString:@"当前还没有人上榜哦～"];
        tip2Stirng.yy_color = kTitleColor999;
        self.qyParm_giftContentLabel.attributedText = tip2Stirng;
        return;
    }
    
    NSMutableAttributedString *basrString = [[NSMutableAttributedString alloc] initWithString:[model.send_user_nickname qyFunc_returnMaxLengthStr:5]];
    basrString.yy_color = kTitleColor222;
    
    NSMutableAttributedString *tipStr2 = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"对%@，壕刷 ",model.send_gift_text]];
    tipStr2.yy_color = kTitleColor999;

    NSMutableAttributedString *name2 = [[NSMutableAttributedString alloc] initWithString:[model.get_user_nickname qyFunc_returnMaxLengthStr:5]];
    name2.yy_color = kTitleColor222;
    [tipStr2 insertAttributedString:name2 atIndex:1];
    
    [basrString appendAttributedString:tipStr2];
    NSMutableAttributedString *tip2Stirng = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@x%@",model.gift_name,model.gift_number]];
    tip2Stirng.yy_color = kPinkColor;
    [basrString appendAttributedString:tip2Stirng];
    self.qyParm_giftContentLabel.attributedText = basrString;
}

- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/index") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];




        QYCLA_PublicHotBaseModel *qyParm_publicModel = [QYCLA_PublicHotBaseModel qyFunc_modelWithJson:d];
        [weakSelf refreshTopLine:qyParm_publicModel.top_msg];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getGiftTopMsgRanking") pamameters:@{@"page":@(1),kHMD("pagesize"):@(1),@"type":kHMD("latest_max")} qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];

        NSArray *list = [NSArray yy_modelArrayWithClass:[SWEETGiftHeadLineModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];

        if (list.count > 0) {
            [weakSelf refreshGiftTopLine:list[0]];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)qyFunc_publicHeadline:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    QYCLA_PublicHeadlineModel *headeModel = [QYCLA_PublicHeadlineModel qyFunc_modelWithJson:data];
    [self refreshTopLine:headeModel];
}

- (void)qyFunc_giftHeadline:(NSNotification *)noti {
    NSDictionary *data = noti.object;
    if (![data objectForKey:kHMD("send_user")]) {

        return;
    }
    NSDictionary *dic = [data objectForKey:kHMD("send_user")];

    if ([dic objectForKey:@"user_id"] && ![[dic objectForKey:@"user_id"] isEqualToString:@"0"]) {



        SWEETGiftHeadLineModel *model = [SWEETGiftHeadLineModel new];
        model.send_user_avatar = [dic objectForKey:@"user_avatar"];


        model.send_user_id = [dic objectForKey:@"user_id"];


        model.send_user_nickname = [dic objectForKey:@"user_nickname"];


        
        NSDictionary *dic2 = [data objectForKey:kHMD("get_user")];

        model.get_user_avatar = [dic2 objectForKey:@"user_avatar"];


        model.get_user_id = [dic2 objectForKey:@"user_id"];


        model.get_user_nickname = [dic2 objectForKey:@"user_nickname"];



        NSDictionary *dic3 = [data objectForKey:kHMD("gift")];


        model.gift_name = [dic3 objectForKey:kHMD("gift_name")];

        model.gift_number = [dic3 objectForKey:kHMD("gift_number")];

        
        model.send_gift_text = [data objectForKey:kHMD("send_gift_text")];

        [self refreshGiftTopLine:model];
    }
}




- (void)setupView {
    UIView *headlin1 = [UIView new];
    self.headLineView1 = headlin1;
    [self addSubview:headlin1];
    headlin1.size = self.size;
    headlin1.origin = CGPointMake(0, 0);
    [self returnView:false :headlin1];
    
    UIView *headlin2 = [UIView new];
    self.headLineView2 = headlin2;
    [self addSubview:headlin2];
    headlin2.size = self.size;
    headlin2.origin = CGPointMake(0, 0);
    [self returnView:true :headlin2];
    headlin2.mj_y = kScaleWidth(54);
    
}

- (void)viewShow {
    self.qyParm_canAnim = true;
    [self showAnim];
}
- (void)viewHide{
    self.qyParm_canAnim = false;
    [NSNotification cancelPreviousPerformRequestsWithTarget:self];
    [self showAnim];
}


- (void)showAnim {
    CGFloat h = kScaleWidth(54);
    if (self.qyParm_canAnim) {
        [self performSelector:@selector(showAni1) withObject:nil afterDelay:3];
    }else{
        self.headLineView1.mj_y = 0;
        self.headLineView2.mj_y = h;
    }
}

- (void)showAni1 {
    MJWeakSelf
    CGFloat h = kScaleWidth(54);
    [UIView animateWithDuration:0.4 delay:0 options:UIViewAnimationOptionTransitionFlipFromTop|UIViewAnimationOptionAllowUserInteraction animations:^{
        weakSelf.headLineView1.mj_y = -h;
        weakSelf.headLineView2.mj_y = 0;
    } completion:^(BOOL finished) {
        weakSelf.headLineView1.mj_y = h;
        [weakSelf performSelector:@selector(showAni2) withObject:nil afterDelay:3];
    }];
}

- (void)showAni2 {
    MJWeakSelf
    CGFloat h = kScaleWidth(54);
    [UIView animateWithDuration:0.4 delay:0 options:UIViewAnimationOptionTransitionFlipFromTop|UIViewAnimationOptionAllowUserInteraction animations:^{
        weakSelf.headLineView1.mj_y = 0;
        weakSelf.headLineView2.mj_y = -h;
    } completion:^(BOOL finished) {
        weakSelf.headLineView2.mj_y = h;
        [weakSelf showAnim];
    }];
}

- (UIView *)returnView:(BOOL)isGift  :(UIView *)headlin1{
    UIView *qyParm_headerLineView = [[UIView alloc] init];
    qyParm_headerLineView.backgroundColor = kColor(0xF5F6FA);
    [headlin1 addSubview:qyParm_headerLineView];
    qyParm_headerLineView.whc_Size(kWidth - kScaleWidth(32), kScaleWidth(40)).whc_Center(0, 0);
    
    UIView *rightView = [[UIView alloc] init];
    rightView.backgroundColor = [UIColor bm_colorGradientChangeWithSize:CGSizeMake(kScaleWidth(48), kScaleWidth(40)) direction:(IHGradientChangeDirectionUpwardDiagonalLine) startColor:isGift?kColor(0xFFA681): kColor(0xFF79E2) endColor:isGift?kColor(0xFF5F9A): kColor(0xA659FF)];
    [qyParm_headerLineView addSubview:rightView];
    
    [rightView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.bottom.equalTo(qyParm_headerLineView);
        make.width.offset(kScaleWidth(48));
    }];
    
    UIImageView *qyParm_iconImgView = [[UIImageView alloc] init];
    UIImageView *headlineImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("msg_header_icon")]];
    UIImageView *headTipImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:isGift?kHMD("msg_header_gift"):kHMD("msg_header_tip")]];

    [rightView addSubview:qyParm_iconImgView];
    [headlin1 addSubview:headTipImgView];
    [rightView addSubview:headlineImgView];
    [qyParm_iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(28), kScaleWidth(28)));
        make.center.equalTo(rightView);
    }];
    
    [headlineImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(rightView);
    }];
    
    [headTipImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(rightView.mas_right).offset(-kScaleWidth(15));
        make.bottom.equalTo(rightView.mas_top).offset(kScaleWidth(8));
    }];
    
    UILabel *tip2Label = [[UILabel alloc] init];
    tip2Label.font = kGlobelRegularFont(12);
    tip2Label.textColor = kTitleColor999;
    [qyParm_headerLineView addSubview:tip2Label];
    
    

    [tip2Label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(8));
        make.left.equalTo(rightView.mas_right).offset(kScaleWidth(8));;
        make.centerY.equalTo(rightView);
    }];
    
    UIButton *qyParm_rightBtn = [[UIButton alloc] init];
    [qyParm_headerLineView addSubview:qyParm_rightBtn];
    [qyParm_rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(qyParm_headerLineView);
    }];
    
    MJWeakSelf
    [qyParm_rightBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        if (isGift)
            [weakSelf clickView2];
        else
            [weakSelf clickView];
    }];
    
    kCornerViewBorderRadius(qyParm_iconImgView, kScaleWidth(14), 1, [UIColor whiteColor]);
    kCornerViewBorderRadius(rightView, kScaleWidth(6), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(qyParm_headerLineView, kScaleWidth(6), 0, [UIColor clearColor]);


    if (isGift) {
        NSMutableAttributedString *tip2Stirng = [[NSMutableAttributedString alloc] initWithString:@"当前还没有人上榜哦～"];
        tip2Stirng.yy_color = kTitleColor999;
        tip2Label.attributedText = tip2Stirng;
    }else{
        NSMutableAttributedString *basrString = [[NSMutableAttributedString alloc] initWithString:@"暂无头条"];
        basrString.yy_color = kTitleColor222;
        NSMutableAttributedString *tip2Stirng = [[NSMutableAttributedString alloc] initWithString:@"  点击进入热聊大厅，看大家都在聊些什么~"];
        tip2Stirng.yy_color = kTitleColor999;
        [basrString appendAttributedString:tip2Stirng];
        tip2Label.attributedText = basrString;
    }
    qyParm_iconImgView.hidden = true;
    if (isGift) {
        self.qyParm_giftUserIconImgView = qyParm_iconImgView;
        self.qyParm_giftUserIconBgImgView = headlineImgView;
        self.qyParm_giftContentLabel = tip2Label;
    }else{
        self.qyParm_userIconImgView = qyParm_iconImgView;
        self.qyParm_userIconBgImgView = headlineImgView;
        self.qyParm_contentLabel = tip2Label;
    }

    return qyParm_headerLineView;
}


- (void)clickView2 {
    if (self.qyParm_isRoom) {
        [QYCLA_MGJRouter openURL:kHMD("xz_/room/HotVC")];


    }else{
        [QYCLA_MGJRouter openURL:kHMD("xz_/msg/hot")];


    }
}
- (void)clickView {
    if (self.qyParm_isRoom) {
        [QYCLA_MGJRouter openURL:kHMD("xz_/room/HotVC")];


    }else{
        [QYCLA_MGJRouter openURL:kHMD("xz_/msg/hot/gift")];


    }
}



@end
