
#import "QYCLA_FillInCertificationInfoView.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_UserCertificationController.h"
#import "QYCLA_UserCertificationModel.h"
#import "QYCLA_YZEUploadProcessTool.h"
#import "UILabel+YBAttributeTextTapAction.h"

#import <AliyunIdentityManager/AliyunIdentityPublicApi.h>

#import "QYCLA_Loading.h"


@interface YZEFillInCertificationInfoModel : NSObject
@property (nonatomic , copy) NSString              * certify_id;
@property (nonatomic , copy) NSString              * order_id;

@end

@implementation YZEFillInCertificationInfoModel
@end


@interface YZEFillInCertificationInfoButton : QYCLA_CustomButton

@property (nonatomic, weak) UIImageView *qyParm_coverImageView;
@property (nonatomic, weak) UIImageView *qyParm_mask;

@end


@implementation YZEFillInCertificationInfoButton

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.qyParm_customType = YZECustomTypeTitleBottomImageTopCenter;
        self.margin = kScaleWidth(10);
        [self setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_certification_add")] forState:UIControlStateNormal];

        [self setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        self.titleLabel.font = kGlobelRegularFont(12);
        
        UIImageView *qyParm_mask = [[UIImageView alloc] init];
        [self addSubview:qyParm_mask];
        self.qyParm_mask = qyParm_mask;
        
        
        UIImageView *qyParm_coverImageView = [[UIImageView alloc] init];
        qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:qyParm_coverImageView];
        self.qyParm_coverImageView = qyParm_coverImageView;
        
        
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_mask.frame = self.bounds;
    
    self.qyParm_coverImageView.frame = self.bounds;
    [self.qyParm_coverImageView qyFunc_cornerAllCornersWithCornerRadius:3.f];
    
    
    CAShapeLayer *border = [CAShapeLayer layer];
    border.strokeColor = kColor(0xEEEEEE).CGColor;
    border.fillColor = [UIColor clearColor].CGColor;
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:self.qyParm_mask.bounds cornerRadius:5];
    border.path = path.CGPath;
    
    border.frame = self.qyParm_mask.bounds;
    border.lineWidth = 2.f;

    border.lineDashPattern = @[@5, @5];
    self.qyParm_mask.layer.cornerRadius = 3.f;
    self.qyParm_mask.layer.masksToBounds = YES;
    [self.qyParm_mask.layer addSublayer:border];
}

@end

@interface QYCLA_FillInCertificationInfoView ()

@property (nonatomic, weak) UIScrollView *scrollView;

@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UITextField *qyParm_nicknameTF;
@property (nonatomic, weak) CALayer *qyParm_nicknameLine;

@property (nonatomic, weak) UILabel *qyParm_identityCardLabel;
@property (nonatomic, weak) UITextField *qyParm_identityCardTF;
@property (nonatomic, weak) CALayer *qyParm_identityCardLine;

@property (nonatomic, weak) UILabel *qyParm_firstTipsLabel;
@property (nonatomic, weak) YZEFillInCertificationInfoButton *qyParm_frontButton;
@property (nonatomic, weak) YZEFillInCertificationInfoButton *qyParm_backButton;


@property (nonatomic, weak) UILabel *qyParm_secondTipsLabel;
@property (nonatomic, weak) UIImageView *qyParm_sampleImageView;
@property (nonatomic, weak) YZEFillInCertificationInfoButton *qyParm_handButton;

@property (nonatomic, weak) UIButton *qyParm_submitButton;

@property (nonatomic, strong) NSMutableDictionary *parameters;


@property (nonatomic, strong) UIButton *qyParm_protocolBtn;

@property (nonatomic, strong) UIButton *qyParm_protocolShowBtn;

@property (nonatomic, weak) UILabel *qyParm_cerTipLabel;
@property (nonatomic, weak) UILabel *qyParm_seletdTipLab;
@property (nonatomic, weak) UILabel *qyParm_recommendLab;

@property (nonatomic, weak) UIButton *qyParm_zfbBtn;
@property (nonatomic, weak) UIButton *qyParm_perBtn;

@property (nonatomic, strong) NSArray *qyParm_perCerArrViews;

@property (nonatomic, copy) NSString *order_id;
@property (nonatomic, copy) NSString *certify_id;

@end

@implementation QYCLA_FillInCertificationInfoView

- (instancetype)init {
    
    if (self = [super init]) {
     
        [self qyFunc_setUpView];
        
        
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.bounces = NO;
    scrollView.showsVerticalScrollIndicator = NO;
    [self addSubview:scrollView];
    self.scrollView = scrollView;
    
    UILabel *qyParm_seletdTipLab = [[UILabel alloc] init];
    qyParm_seletdTipLab.textColor = kTitleColor999;
    qyParm_seletdTipLab.font = kGlobelRegularFont(14);
    qyParm_seletdTipLab.text = @"认证方式";
    qyParm_seletdTipLab.hidden = true;
    [scrollView addSubview:qyParm_seletdTipLab];
    _qyParm_seletdTipLab = qyParm_seletdTipLab;
    
    UIButton *zfbCerBtn = [[UIButton alloc] init];
    zfbCerBtn.tag = 0;
    zfbCerBtn.titleLabel.font = kGlobelRegularFont(14);
    [zfbCerBtn setTitle:@" 快捷认证" forState:UIControlStateNormal];

    [zfbCerBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [zfbCerBtn setTitleColor:kTitleColor222 forState:UIControlStateSelected];
    [zfbCerBtn addTarget:self action:@selector(qyFunc_touchChange:) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:zfbCerBtn];
    
    
    
    UIButton *perCerBtn = [[UIButton alloc] init];
    perCerBtn.tag = 1;
    perCerBtn.titleLabel.font = kGlobelRegularFont(14);
    [perCerBtn setTitle:@" 人工认证" forState:UIControlStateNormal];

    [perCerBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [perCerBtn setTitleColor:kTitleColor222 forState:UIControlStateSelected];
    [perCerBtn addTarget:self action:@selector(qyFunc_touchChange:) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:perCerBtn];
    
    
    _qyParm_zfbBtn = zfbCerBtn;
    _qyParm_perBtn = perCerBtn;
    
    
    
    UIView *leftView = [[UIView alloc] init];
    leftView.size = CGSizeMake(kMargin16, kMargin16);
    UITextField *qyParm_nicknameTF = [[UITextField alloc] init];
    qyParm_nicknameTF.textColor = kColor(0x333333);
    qyParm_nicknameTF.font = kGlobelRegularFont(12);
    qyParm_nicknameTF.backgroundColor = kBackgroundColor;
    qyParm_nicknameTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:@"请输入您的真实姓名"];
    qyParm_nicknameTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_nicknameTF.leftView = leftView;
    [scrollView addSubview:qyParm_nicknameTF];
    self.qyParm_nicknameTF = qyParm_nicknameTF;
    
    CALayer *qyParm_nicknameLine = [CALayer layer];
    qyParm_nicknameLine.backgroundColor = kColor(0xf1f1f1).CGColor;
    [scrollView.layer addSublayer:qyParm_nicknameLine];
    self.qyParm_nicknameLine = qyParm_nicknameLine;
    
    
    
    UIView *cardView = [[UIView alloc] init];
    cardView.size = CGSizeMake(kMargin16, kMargin16);
    UITextField *qyParm_identityCardTF = [[UITextField alloc] init];
    qyParm_identityCardTF.textColor = kColor(0x333333);
    qyParm_identityCardTF.font = kGlobelRegularFont(12);
    qyParm_identityCardTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:@"请输入您的身份证号"];
    qyParm_identityCardTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_identityCardTF.leftView = cardView;
    qyParm_identityCardTF.backgroundColor = kBackgroundColor;
    [scrollView addSubview:qyParm_identityCardTF];
    self.qyParm_identityCardTF = qyParm_identityCardTF;
    
    
    CALayer *qyParm_identityCardLine = [CALayer layer];
    qyParm_identityCardLine.backgroundColor = kColor(0xf1f1f1).CGColor;
    [scrollView.layer addSublayer:qyParm_identityCardLine];
    self.qyParm_identityCardLine = qyParm_identityCardLine;
    
    
    UILabel *qyParm_firstTipsLabel = [[UILabel alloc] init];
    qyParm_firstTipsLabel.textColor = kTitleColor999;
    qyParm_firstTipsLabel.font = kGlobelRegularFont(14);
    qyParm_firstTipsLabel.text = @"上传证件";
    [scrollView addSubview:qyParm_firstTipsLabel];
    self.qyParm_firstTipsLabel = qyParm_firstTipsLabel;
    
    
    YZEFillInCertificationInfoButton *qyParm_frontButton = [[YZEFillInCertificationInfoButton alloc] init];
    [qyParm_frontButton setTitle:@"正面照" forState:UIControlStateNormal];
    [qyParm_frontButton addTarget:self action:@selector(qyFunc_addFront) forControlEvents:UIControlEventTouchUpInside];
    [scrollView addSubview:qyParm_frontButton];
    self.qyParm_frontButton = qyParm_frontButton;
    
    
    YZEFillInCertificationInfoButton *qyParm_backButton = [[YZEFillInCertificationInfoButton alloc] init];
    [qyParm_backButton setTitle:@"反面照" forState:UIControlStateNormal];
    [qyParm_backButton addTarget:self action:@selector(qyFunc_addBack) forControlEvents:UIControlEventTouchUpInside];
    [scrollView addSubview:qyParm_backButton];
    self.qyParm_backButton = qyParm_backButton;
    
    
    UILabel *qyParm_secondTipsLabel = [[UILabel alloc] init];
    qyParm_secondTipsLabel.textColor = kTitleColor999;
    qyParm_secondTipsLabel.font = kGlobelRegularFont(14);
    qyParm_secondTipsLabel.text = @"手持身份证正照片（证件照片与号码清晰可辨）";
    [scrollView addSubview:qyParm_secondTipsLabel];
    self.qyParm_secondTipsLabel = qyParm_secondTipsLabel;
    
    
    UIImageView *qyParm_sampleImageView = [[UIImageView alloc] init];
    qyParm_sampleImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("user_certification_sample")];

    [scrollView addSubview:qyParm_sampleImageView];
    self.qyParm_sampleImageView = qyParm_sampleImageView;
    
    
    YZEFillInCertificationInfoButton *qyParm_handButton = [[YZEFillInCertificationInfoButton alloc] init];
    [qyParm_handButton setTitle:@"手持正面照" forState:UIControlStateNormal];
    [qyParm_handButton addTarget:self action:@selector(qyFunc_addHand) forControlEvents:UIControlEventTouchUpInside];
    [scrollView addSubview:qyParm_handButton];
    self.qyParm_handButton = qyParm_handButton;
    
    
    UILabel *qyParm_cerTipLabel = [[UILabel alloc] init];
    qyParm_cerTipLabel.numberOfLines = 0;
    [scrollView addSubview:qyParm_cerTipLabel];
    _qyParm_cerTipLabel = qyParm_cerTipLabel;
    
    NSMutableAttributedString *bastring2 = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"认证说明:\n1、 账号通过实名认证后不可修改；\n2、不匹配的认证信息将导致实名认证被驳回；\n3、您的认证信息会在%@享有最高优先级的隐私保护,请放心认证。",kPRODUCTNAME]];
    bastring2.yy_font = kGlobelRegularFont(12);
    bastring2.yy_color = kTitleColor999;
    bastring2.yy_paragraphSpacing = kScaleWidth(5);
    qyParm_cerTipLabel.attributedText = bastring2;
    
    
    
    UIButton *qyParm_submitButton = [[UIButton alloc] init];
    qyParm_submitButton.backgroundColor = kThemeColor;
    qyParm_submitButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_submitButton setTitle:@"提交" forState:UIControlStateNormal];
    [qyParm_submitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_submitButton addTarget:self action:@selector(qyFunc_touchSubmit) forControlEvents:UIControlEventTouchUpInside];
    [self.scrollView addSubview:qyParm_submitButton];
    self.qyParm_submitButton = qyParm_submitButton;
    
    
    self.qyParm_protocolBtn = [[UIButton alloc] init];
    [self.qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_normol_cer")] forState:(UIControlStateNormal)];

    [self.qyParm_protocolBtn setImage:[UIImage imageNamed:kHMD("ios_seleted_cer")] forState:(UIControlStateSelected)];

    [self.qyParm_protocolBtn setTitle:@"  我已阅读并同意《实名认证协议》" forState:(UIControlStateNormal)];
    [self.qyParm_protocolBtn setTitleColor:kTitleColor666 forState:(UIControlStateNormal)];
    self.qyParm_protocolBtn.titleLabel.font = kGlobelMediumFont(10);
    [self.scrollView addSubview:self.qyParm_protocolBtn];
    
    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:@"  我已阅读并同意"];
    baseString.yy_color = kTitleColor666;
    
    NSMutableAttributedString *baseString1 = [[NSMutableAttributedString alloc] initWithString:@"《实名认证协议》"];
    baseString1.yy_color = kColor(0x7B85F7);
    [baseString appendAttributedString:baseString1];
    
    [self.qyParm_protocolBtn.titleLabel setAttributedText:baseString];
    [self.qyParm_protocolBtn.titleLabel setQyParm_enabledTapEffect:false];
    [self.qyParm_protocolBtn.titleLabel qyFunc_addAttributeTapActionWithStrings:@[@"《实名认证协议》"] tapClicked:^(NSString *string, NSRange range, NSInteger index) {
        
        
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCOUserCerPtotocol qyFunc_returnWebUrl]];

    }];
    
    [self.qyParm_protocolBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(UIButton *  _Nonnull sender) {
        sender.selected = !sender.selected;
    }];
    
    
    _qyParm_perCerArrViews = @[qyParm_firstTipsLabel,qyParm_frontButton,qyParm_backButton,qyParm_secondTipsLabel,qyParm_sampleImageView,qyParm_handButton];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self qyFunc_touchChange:zfbCerBtn];
    });
}

- (void)qyFunc_addFront {
    kWeakObj(self);
    [(QYCLA_UserCertificationController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        self.parameters[kHMD("front_img")] = url;
        [self.qyParm_frontButton.qyParm_coverImageView qyFunc_setImageWithUrl:url];
        
    }];
    
}

- (void)qyFunc_addBack {
    kWeakObj(self);
    [(QYCLA_UserCertificationController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        
        self.parameters[kHMD("back_img")] = url;
        [self.qyParm_backButton.qyParm_coverImageView qyFunc_setImageWithUrl:url];
    }];
    
}

- (void)qyFunc_addHand {
    kWeakObj(self);
    [(QYCLA_UserCertificationController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        kStrongObj(self);
        self.parameters[kHMD("user_img")] = url;
        [self.qyParm_handButton.qyParm_coverImageView qyFunc_setImageWithUrl:url];
        
        
    }];
    
}

- (void)qyFunc_touchSubmit {
    
    
    if (!self.qyParm_protocolBtn.selected) {
        [Toast showTipsViewWithString:@"请先同意实名认证协议~"];
        return;
    }
    
    if (!self.qyParm_nicknameTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入您的真实姓名"];
        [self.qyParm_nicknameTF becomeFirstResponder];
        return;
    }
    if (!self.qyParm_identityCardTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入您的身份证号"];
        [self.qyParm_identityCardTF becomeFirstResponder];
        return;
    }
    
    if (self.qyParm_zfbBtn.selected) {
        [self FastCer];
        return;
    }
    
    if (!((NSString *)[self.parameters valueForKey:kHMD("front_img")]).isNotBlank) {

        [Toast showTipsViewWithString:@"请上传身份证正面照"];
        return;
    }
    
    if (!((NSString *)[self.parameters valueForKey:kHMD("back_img")]).isNotBlank) {

        [Toast showTipsViewWithString:@"请上传身份证反面照"];
        return;
    }
    
    if (!((NSString *)[self.parameters valueForKey:kHMD("user_img")]).isNotBlank) {

        [Toast showTipsViewWithString:@"请上传手持身份证照片"];
        return;
    }
    
    self.parameters[kHMD("realname")] = self.qyParm_nicknameTF.text;

    self.parameters[kHMD("number")] = self.qyParm_identityCardTF.text;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/addCertification") pamameters:self.parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        
        QYCLA_UserCertificationModel *qyParm_certificationModel = [QYCLA_UserCertificationModel qyFunc_modelWithJson:data];
        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        
        qyParm_userModel.user_certification_flg = qyParm_certificationModel.user_certification_flg;
        
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_fillInfoView:didSubmitSuccessWithModel:)]) {
            [self.delegate qyParm_fillInfoView:self didSubmitSuccessWithModel:qyParm_certificationModel];
        }
        
        [QYCLA_MGJRouter openURL:kHMD("xz_/tijiao")];


        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
}


- (void)qyFunc_touchChange:(UIButton *)btn {
    self.qyParm_zfbBtn.selected = false;
    self.qyParm_perBtn.selected = false;
    
    
    
    btn.selected = true;
    
    
    [QYCLA_MGJRouter openURL:kHMD("xz_/changeIndex") withUserInfo:@{kHMD("index"):@(btn.tag).stringValue} completion:nil];

    
    CGFloat submitButtonY = self.height - kScaleWidth(90) - kSafeAreaBottomHeight;

    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_cerTipLabel.top = btn == self.qyParm_zfbBtn ? self.qyParm_identityCardTF.bottom + kScaleWidth(40) : self.qyParm_handButton.bottom + kScaleWidth(20);
        self.qyParm_submitButton.top = btn != self.qyParm_zfbBtn ? _qyParm_cerTipLabel.bottom : submitButtonY;
        self.qyParm_protocolBtn.top = self.qyParm_submitButton.bottom + kMargin15;
        [_qyParm_perCerArrViews enumerateObjectsUsingBlock:^(UIView *obj, NSUInteger idx, BOOL * _Nonnull stop) {
            obj.alpha = btn != self.qyParm_zfbBtn;
        }];
    }];

    self.scrollView.contentSize = CGSizeMake(kWidth-kScaleWidth(32), self.qyParm_protocolBtn.bottom + kMargin20);
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.scrollView.frame = self.bounds;
    
    self.qyParm_seletdTipLab.frame = CGRectMake(kMargin16, kScaleWidth(20), kScaleWidth(60), kScaleWidth(16));
    
    CGFloat zfbX = kMargin16;
    CGFloat zfbH = kScaleWidth(25);
    CGFloat zfbW = kScaleWidth(63);
    CGFloat zfbY = kMargin16;
    self.qyParm_zfbBtn.frame = CGRectMake(zfbX, zfbY, zfbW, zfbH);
    self.qyParm_perBtn.frame = CGRectMake(self.qyParm_zfbBtn.right + kScaleWidth(24), self.qyParm_zfbBtn.top, zfbW, zfbH);
    
    
    CGFloat recomH = kScaleWidth(16.5);
    CGFloat recomW = kScaleWidth(31);
    CGFloat recomX = self.qyParm_zfbBtn.right - recomW;
    CGFloat recomY = self.qyParm_zfbBtn.top - recomH*0.5;
    self.qyParm_recommendLab.frame = CGRectMake(recomX, recomY, recomW, recomH);
    
    [self.qyParm_recommendLab qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight | UIRectCornerBottomRight) cornerRadius:kScaleWidth(8)];
    
    CGFloat nicknameLabelH = kScaleWidth(16);
    CGFloat nicknameLabelX = kMargin16;
    CGFloat nicknameLabelY = self.qyParm_perBtn.bottom + kScaleWidth(28);
    CGFloat nicknameLabelW = kScaleWidth(60);
    
    CGFloat nicknameTFH = kScaleWidth(48);
    CGFloat nicknameTFX = kMargin16;
    CGFloat nicknameTFY = self.qyParm_zfbBtn.bottom + kScaleWidth(34);
    CGFloat nicknameTFW = kWidth - ((kWidth == self.width) ? kScaleWidth(32) : kScaleWidth(64));
    
    self.qyParm_nicknameTF.frame = CGRectMake(nicknameTFX, nicknameTFY, nicknameTFW, nicknameTFH);
    
    
    
    
    
    
    CGFloat identityCardLabelX = nicknameLabelX;
    CGFloat identityCardLabelY = self.qyParm_nicknameTF.bottom + kScaleWidth(32);
    CGFloat identityCardLabelW = self.qyParm_nicknameLabel.width;
    CGFloat identityCardLabelH = nicknameLabelH;
    
    
    CGFloat identityCardTFX = self.qyParm_identityCardLabel.right + kMargin16;
    CGFloat identityCardTFY = self.qyParm_nicknameTF.bottom + kScaleWidth(24);
    CGFloat identityCardTFW = kScaleWidth(269);
    CGFloat identityCardTFH = nicknameTFH;
    self.qyParm_identityCardTF.frame = CGRectMake(identityCardTFX, identityCardTFY, nicknameTFW, nicknameTFH);
    
    [self.qyParm_identityCardTF qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(4)];
    [self.qyParm_nicknameTF qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(4)];
    
    
    
    
    CGFloat firstTipsLabelX = nicknameLabelX;
    CGFloat firstTipsLabelY = self.qyParm_identityCardTF.bottom + kScaleWidth(20);
    CGFloat firstTipsLabelW = nicknameLabelW;
    CGFloat firstTipsLabelH = nicknameLabelH;
    self.qyParm_firstTipsLabel.frame = CGRectMake(firstTipsLabelX, firstTipsLabelY, firstTipsLabelW, firstTipsLabelH);
    
    
    CGFloat frontButtonX = nicknameLabelX;
    CGFloat frontButtonY = self.qyParm_firstTipsLabel.bottom + kScaleWidth(17);
    CGFloat frontButtonW = (kWidth-kScaleWidth(80))/2;
    CGFloat frontButtonH = kScaleWidth(98);
    self.qyParm_frontButton.frame = CGRectMake(frontButtonX, frontButtonY, frontButtonW, frontButtonH);
    
    
    CGFloat backButtonW = frontButtonW;
    CGFloat backButtonH = frontButtonH;
    CGFloat backButtonX = self.scrollView.width - backButtonW - frontButtonX;
    CGFloat backButtonY = frontButtonY;
    self.qyParm_backButton.frame = CGRectMake(backButtonX, backButtonY, backButtonW, backButtonH);
    
    
    CGFloat secondTipsLabelX = nicknameLabelX;
    CGFloat secondTipsLabelY = self.qyParm_frontButton.bottom + kScaleWidth(20);
    CGFloat secondTipsLabelW = self.scrollView.width - nicknameLabelX;
    CGFloat secondTipsLabelH = nicknameLabelH;
    self.qyParm_secondTipsLabel.frame = CGRectMake(secondTipsLabelX, secondTipsLabelY, secondTipsLabelW, secondTipsLabelH);
    
    
    CGFloat sampleImageViewX = nicknameLabelX;
    CGFloat sampleImageViewY = self.qyParm_secondTipsLabel.bottom + kScaleWidth(17);
    CGFloat sampleImageViewW = frontButtonW;
    CGFloat sampleImageViewH = frontButtonH;
    self.qyParm_sampleImageView.frame = CGRectMake(sampleImageViewX, sampleImageViewY, sampleImageViewW, sampleImageViewH);
    
    CGFloat handButtonX = backButtonX;
    CGFloat handButtonY = sampleImageViewY;
    CGFloat handButtonW = frontButtonW;
    CGFloat handButtonH = frontButtonH;
    self.qyParm_handButton.frame = CGRectMake(handButtonX, handButtonY, handButtonW, handButtonH);
    
    _qyParm_cerTipLabel.frame = CGRectMake(nicknameLabelX, self.qyParm_handButton.bottom + kScaleWidth(20), (kWidth-kScaleWidth(32)) - nicknameLabelX*2, kScaleWidth(120));
    
    CGFloat submitButtonH = kScaleWidth(40);
    CGFloat submitButtonW = kScaleWidth(212);
    CGFloat submitButtonX = (self.scrollView.width - submitButtonW) *0.5;
    CGFloat submitButtonY = self.height - submitButtonH - kScaleWidth(50) - kSafeAreaBottomHeight;
    
    self.qyParm_submitButton.frame = CGRectMake(submitButtonX, submitButtonY, submitButtonW, submitButtonH);
    [self.qyParm_submitButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_submitButton.height * 0.5];
    
    
    float qyParm_protocolBtnW = kScaleWidth(180);
    float qyParm_protocolBtnX = (self.width - qyParm_protocolBtnW) * 0.5;
    
    self.qyParm_protocolBtn.frame = CGRectMake(qyParm_protocolBtnX, self.qyParm_submitButton.bottom + 15, qyParm_protocolBtnW, 20);
}

- (NSMutableDictionary *)parameters {
    
    if (!_parameters) {
        _parameters = [NSMutableDictionary dictionary];
    }
    return _parameters;
}







- (void)FastCer {
    
    NSDictionary *dic = [AliyunIdentityManager getMetaInfo];
    NSDictionary *qyParm_dict = @{kHMD("realname") : self.qyParm_nicknameTF.text,kHMD("number") : self.qyParm_identityCardTF.text,kHMD("mate_info"):[dic yy_modelToJSONString]};
    if (_qyParm_isPlay) {
        [QYCLA_BuriedPointTool insertData:kHMD("apply_real_name")];
    }
    
    
    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/aliCloudUserCertificationInit") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        YZEFillInCertificationInfoModel *model = [YZEFillInCertificationInfoModel yy_modelWithDictionary:responseObject[@"d"]];
        weakSelf.order_id = model.order_id;
        weakSelf.certify_id = model.certify_id;
        
        [QYCLA_MGJRouter openURL:kHMD("xz_/tijiao")];
        [[QYCLA_Loading shareInstance] qyFunc_showLoading2];
            
        [[AliyunIdentityManager sharedInstance] verifyWith:model.certify_id extParams:@{kHMD("currentCtr"):[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor]} onCompletion:^(ZIMResponse *response) {

            [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
            
            dispatch_async(dispatch_get_main_queue(), ^{
                 NSString *title = @"刷脸成功";
                 switch (response.code) {
                     case ZIMResponseSuccess: 
                         [Toast showTipsViewWithString:@"认证成功"];
                         [weakSelf qyParm_didBecomeActive];
                         return;
                         break;
                     case ZIMInterrupt:   
                         title = @"用户退出";
                         break;
                     case ZIMNetworkfail: 
                         title = @"网络错误";
                         break;
                     case ZIMTIMEError: 
                         title = @"设备时间设置不对";
                         break;
                     case ZIMResponseFail: 
                         title = @"刷脸失败";
                         break;
                     case ZIMInternalError:   
                         title = @"初始化失败";
                         break;
                     default:
                         break;
                 }
                [Toast showTipsViewWithString:title];
            });
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [[QYCLA_Loading shareInstance]qyFunc_hideLoading];
    } showLoading:true];
    
}



- (void)qyParm_didBecomeActive {
    if (!self.order_id.isNotBlank) return;

    NSDictionary *qyParm_dict = @{kHMD("order_id"):self.order_id,kHMD("certify_id"):self.certify_id};



    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/aliCloudUserCertificationResult") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {



        NSString *qyParm_check_flg = [responseObject[@"d"] objectForKey:kHMD("check_flg")];

        
        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];

        qyParm_userModel.user_certification_flg = qyParm_check_flg;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];


        QYCLA_UserCertificationModel *qyParm_certificationModel = [QYCLA_UserCertificationModel new];
        qyParm_certificationModel.real_name = self.qyParm_nicknameTF.text;
        qyParm_certificationModel.id_number = self.qyParm_identityCardTF.text;
        qyParm_certificationModel.certificationType = qyParm_userModel.certificationType;

        if (self.delegate && [self.delegate respondsToSelector:@selector(qyParm_fillInfoView:didSubmitSuccessWithModel:)]) {
            [self.delegate qyParm_fillInfoView:self didSubmitSuccessWithModel:qyParm_certificationModel];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];


}



@end
