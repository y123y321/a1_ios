
#import "QYCLA_UserLsjVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_NewAddVoiceController.h"
#import "UITextView+XZTextView.h"

#import "QYCLA_UserLsjView.h"

@interface QYCLA_UserLsjVC ()<UITextViewDelegate>
@property(nonatomic, assign) BOOL isMale;

@property(nonatomic, strong) QYCLA_NewAddVoiceController *voiceVC;

@property(nonatomic, weak) UITextView *textView;

@property(nonatomic, strong) YZEPhonographModel *myModel;
@end

@implementation QYCLA_UserLsjVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"留声机";
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleDefault;
    
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(clickLat) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"查看示例"];
    
    self.isMale = [[QYCLA_UserDefaults qyFunc_getUserModel].user_gender isEqualToString:kMale];

    
    [self setupUI];
    
    
    UIView *view1 = [UIView new];
    view1.backgroundColor = kRed3Color;
    [self.view addSubview:view1];
    view1.whc_TopSpace(kNavigationBarHeight).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(25);
    UILabel *lab12 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(12)];
    lab12.text = @"审核中";
    [view1 addSubview:lab12];
    lab12.whc_Center(0, 0);
    view1.hidden = true;
    view1.tag = 2312421421421;
    
    [self getData];
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_userPhonographWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        weakSelf.myModel = [YZEPhonographModel yy_modelWithDictionary:responseObject];
        [weakSelf refreshView];
    }];

}

- (void)refreshView {
    [self.view viewWithTag:2312421421421].hidden = true;
    if (![self.myModel.phonograph_status isEqualToString:kHMD("none")]) {

        self.textView.dataText = self.myModel.phonograph_text;

        if ([self.myModel.phonograph_status isEqualToString:kHMD("no_pass")]) {

            [self.view viewWithTag:2312421421421].hidden = false;;
            UILabel *lab1 = [self.view viewWithTag:2312421421421].subviews[0];
            lab1.text = @"审核不通过";
        }else if ([self.myModel.phonograph_status isEqualToString:kHMD("wait")]){

            [self.view viewWithTag:2312421421421].hidden = false;
        }
        [self.voiceVC setVoiceurl:self.myModel.phonograph_voice_url];
        [self.voiceVC setVoicedur:@(self.myModel.phonograph_duration).stringValue];
    }
}

- (void)clickLat {
    QYCLA_UserLsjView *view = [QYCLA_UserLsjView new];
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
    
    view.content = self.myModel.sample_user_text;
    [view setUserInfo:self.myModel.sample_user_nickname :kstrForMat(@"ID：", self.myModel.sample_user_number)];

    [view ksetVoiceUrl:self.myModel.sample_user_voice_url];
    [view ksetImgUrl:self.myModel.sample_user_avatar];
}

- (void)uploadInfo:(NSString *)qyParm_urlString with:(NSInteger)duc {
    if (self.textView.text.length > 50) {
        [Toast showTipsViewWithString:@"文字不能多于50个字"];
        return;
    }
    NSDictionary *dic = @{@"text":self.textView.text,kHMD("voice_url"):qyParm_urlString,kHMD("duration"):@(duc)};


    [QYCLA_CommonRequestManager qyFunc_updatePhonographWithParameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        [Toast showTipsViewWithString:@"提交成功,等待审核"];
        [self.navigationController popViewControllerAnimated:true];
    }];
}

- (void)showAnim:(BOOL)isStart {
    
    UIView *view1 = [self.view viewWithTag:82731];
    UIView *view2 = [self.view viewWithTag:82732];
    UIView *view3 = [self.view viewWithTag:82733];
    UIView *view4 = [self.view viewWithTag:82734];

    if (!isStart) {
        view1.layer.anchorPoint = CGPointMake(0.5, 0.5);
        view1.transform = CGAffineTransformIdentity;
        [view2.layer removeAllAnimations];
        [view3.layer removeAllAnimations];
        [view4.layer removeAllAnimations];
        return;
    }
    [UIView animateWithDuration:1 animations:^{
        view1.layer.anchorPoint = CGPointMake(1, 0.5);
        view1.transform = CGAffineTransformMakeRotation(0.5);
    }completion:^(BOOL finished) {
        [view4.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimationByDuration:6] forKey:kHMD("213")];



        CGFloat duc = 2;
        CABasicAnimation *anim0 = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];

        anim0.fromValue = @(1);
        anim0.toValue = @(0);
        anim0.duration = duc;
        anim0.removedOnCompletion = NO;
        anim0.fillMode = kCAFillModeForwards;
        anim0.repeatCount = MAXFLOAT;

        CABasicAnimation *ani3m20 = [CABasicAnimation animationWithKeyPath:kHMD("position")];


        CGPoint poij1 = view4.center;
        ani3m20.fromValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x - 60, poij1.y + 40)];
        ani3m20.toValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x - 100,poij1.y + 60)];
        ani3m20.duration = duc;
        ani3m20.removedOnCompletion = NO;
        ani3m20.fillMode = kCAFillModeForwards;
        ani3m20.repeatCount = MAXFLOAT;


        CABasicAnimation *ani3m202 = [CABasicAnimation animationWithKeyPath:kHMD("position")];

        ani3m202.fromValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x + 40, poij1.y - 30)];
        ani3m202.toValue = [NSValue valueWithCGPoint:CGPointMake(poij1.x + 80,poij1.y - 60)];
        ani3m202.duration = duc;
        ani3m202.removedOnCompletion = NO;
        ani3m202.fillMode = kCAFillModeForwards;
        ani3m202.repeatCount = MAXFLOAT;

        [view2.layer addAnimation:anim0 forKey:@"23"];

        [view3.layer addAnimation:anim0 forKey:@"23"];


        [view2.layer addAnimation:ani3m20 forKey:kHMD("123")];

        [view3.layer addAnimation:ani3m202 forKey:kHMD("1233")];

    }];
    

}



- (void)setupUI {
    NSString *str1 = self.isMale?kHMD("lsjn_"):kHMD("lsjv_");

    UIImageView *bgiMG = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:@"bg"]];

    [self.view addSubview:bgiMG];
    bgiMG.contentMode = UIViewContentModeScaleAspectFill;
    [bgiMG whc_AutoSize:0 top:0 right:0 bottom:0];

    UIImageView *cenImg = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:@"ct"]];

    [self.view addSubview:cenImg];
    
    UIImageView *cenImg2 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:@"rg"]];

    [self.view addSubview:cenImg2];
    
    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.view addSubview:userImg];
    [userImg qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
    UIImageView *topImg = [UIImageView qyFunc_markImageByName:kHMD("lsj_tbgt")];

    [self.view addSubview:topImg];
    
    UIImageView *textImg = [[UIImageView alloc]initWithImage: [kIMAGEMake(kHMD("lsj_tbg"))qyFunc_defaultCapInsetsResizableImage]];

    [self.view addSubview:textImg];
    textImg.userInteractionEnabled = true;

    UITextView *textView = [UITextView new];
    textView.textAlignment = NSTextAlignmentCenter;
    textView.backgroundColor = [UIColor clearColor];
    textView.returnKeyType = UIReturnKeyDone;
    textView.delegate = self;
    [textImg addSubview:textView];
    [textView whc_AutoSize:18 top:14 right:18 bottom:14];
    
    textView.placeholder =  @"点击编辑语音内容";
    textView.placeholderFont = kGlobelRegularFont(12);
    textView.qyParm_placeholderAlignment = NSTextAlignmentCenter;
    self.textView = textView;
    [self addObserverBlockForKeyPath:kHMD("self.textView.contentSize") block:^(id  _Nonnull obj, id  _Nonnull oldVal, id  _Nonnull newVal) {

        textImg.whc_Height(textView.contentSize.height+14+14);
    }];

    

    
    QYCLA_NewAddVoiceController *vc = [QYCLA_NewAddVoiceController new];
    vc.type = YZEEditVoiceSignatureControllerTypeLsj;
    MJWeakSelf
    [vc setQyParm_voiceSkillHandler:^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
        [weakSelf uploadInfo:qyParm_urlString with:qyParm_recordDuration];
    }];
    vc.canUpload = ^BOOL{
        if (!weakSelf.textView.text.isNotBlank || [weakSelf.textView.text isEqualToString:@"点击编辑文字标签"]) {
            weakSelf.textView.text = @"";

            [weakSelf.textView becomeFirstResponder];
            return false;
        }
        return true;
    };
    vc.qyParm_voiceDeleteBlock = ^{
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确定要删除吗？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            [QYCLA_CommonRequestManager qyFunc_deletePhonographWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
                [Toast showTipsViewWithString:@"删除成功"];
                [self.navigationController popViewControllerAnimated:true];
            }];
        }];
    };
    vc.qyParm_voiceStart = ^(BOOL isStart) {
        [weakSelf showAnim:isStart];
    };
    self.voiceVC = vc;
    
    [self.view addSubview:vc.view];
    vc.view.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(160));
    
    cenImg.whc_SizeWH(kScaleWidth(268)).whc_CenterX(0).whc_TopSpace(kScaleWidth(37)+kNavigationBarHeight);
    cenImg2.whc_Size(kScaleWidth(80), kScaleWidth(140)).whc_RightSpace(0).whc_TopSpace(kScaleWidth(27)+kNavigationBarHeight) ;
    userImg.whc_SizeWH(kScaleWidth(120)).whc_CenterToView(CGPointZero, cenImg);
    
    topImg.whc_Size(kScaleWidth(20), kScaleWidth(6)).whc_CenterX(0).whc_BottomSpaceToView(0, textImg);
    textImg.whc_Size(kScaleWidth(218), kScaleWidth(50)).whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(20), cenImg);;
    
    [userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(60)];
    
    
    UIImageView *icon1 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("icon1")]];

    UIImageView *icon2 = [UIImageView qyFunc_markImageByName:[str1 stringByAppendingString:kHMD("icon2")]];


    [self.view addSubview:icon1];
    [self.view addSubview:icon2];
    [self.view bringSubviewToFront:userImg];

    icon1.whc_SizeWH(kScaleWidth(23)).whc_CenterToView(CGPointZero, userImg);
    icon2.whc_Size(kScaleWidth(19), kScaleWidth(23)).whc_CenterToView(CGPointZero, userImg);
    icon1.tag = 82732;
    icon2.tag = 82733;
    cenImg2.tag = 82731;
    userImg.tag = 82734;
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if (![text isEqualToString:@""] && textView.text.length > 50) {

        return NO;
    }
    if ([text isEqualToString:@"\n"]){

        [self.view endEditing:true];
        return NO;
    }
    return true;
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    [self removeObserverBlocks];
}


@end
