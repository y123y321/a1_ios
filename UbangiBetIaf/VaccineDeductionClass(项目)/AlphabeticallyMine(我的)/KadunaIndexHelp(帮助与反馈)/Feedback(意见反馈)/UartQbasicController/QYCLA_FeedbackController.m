
#import "QYCLA_FeedbackController.h"
#import "QYCLA_FeedbackContentView.h"
#import "QYCLA_AddPhotoView.h"
#import "QYCLA_FeedbackContactView.h"
#import "QYCLA_UploadGroupImageTool.h"
#import "QYCLA_StatusToast.h"
#import "QYCLA_WebBaseController.h"

@interface QYCLA_FeedbackController ()
@property (nonatomic, weak) QYCLA_FeedbackContentView *contentView;
@property (nonatomic, weak) QYCLA_AddPhotoView *qyParm_photoView;
@property (nonatomic, weak) QYCLA_FeedbackContactView *qyParm_contactView;
@property (nonatomic, weak) UIButton *qyParm_submitButton;

@end

@implementation QYCLA_FeedbackController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"意见反馈";

    self.maxImagesCount = 4;
    self.allowPickingVideo = NO;
    self.uploadByself = YES;
    
    [self qyFunc_setUpView];
    
}

- (void)qyFunc_setUpView {
    
    QYCLA_FeedbackContentView *contentView = [[QYCLA_FeedbackContentView alloc] init];
    [self.view addSubview:contentView];
    self.contentView = contentView;
    
    QYCLA_AddPhotoView *qyParm_photoView = [[QYCLA_AddPhotoView alloc] init];;
    qyParm_photoView.titleLabel.text = [NSString stringWithFormat:@"图片反馈（最多%ld张）", self.maxImagesCount];
    qyParm_photoView.layout.itemSize = CGSizeMake(kScaleWidth(66), kScaleWidth(66));
    [self.view addSubview:qyParm_photoView];
    self.qyParm_photoView = qyParm_photoView;
    
    QYCLA_FeedbackContactView *qyParm_contactView = [[QYCLA_FeedbackContactView alloc] init];
    [self.view addSubview:qyParm_contactView];
    self.qyParm_contactView = qyParm_contactView;
    
    UIButton *qyParm_submitButton = [[UIButton alloc] init];
    qyParm_submitButton.backgroundColor = kThemeColor;
    qyParm_submitButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_submitButton setTitle:@"提交反馈" forState:UIControlStateNormal];
    [qyParm_submitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_submitButton addTarget:self action:@selector(qyFunc_touchSubmit) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_submitButton];
    self.qyParm_submitButton = qyParm_submitButton;
}

- (void)qyFunc_touchSubmit {
    
    if (!self.contentView.qyParm_feedBackTV.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请描述您遇到的问题"];
        [self.contentView.qyParm_feedBackTV becomeFirstResponder];
        return;
    }
    if (!self.qyParm_contactView.qyParm_contactTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入您的联系方式"];
        [self.qyParm_contactView.qyParm_contactTF becomeFirstResponder];
        return;
    }
    
    kWeakObj(self);
    [QYCLA_UploadGroupImageTool qyFunc_uploadImageWithAssets:self.selectedAssets protos:self.selectedPhotos qySucHandler:^(NSString * _Nonnull urls) {
        
        kStrongObj(self);
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
      
        parameters[kHMD("user_link")] = self.qyParm_contactView.qyParm_contactTF.text;

        parameters[@"content"] = self.contentView.qyParm_feedBackTV.text;


        parameters[kHMD("images")] = urls;

        
        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/feedback") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
            QYCLA_StatusToast *toast = [QYCLA_StatusToast qyFunc_showSuccessWithTitle:@"提交成功" message:@"感谢您对我们的支持与信任，我们将尽快为您解决！"];
            [toast qyFunc_showView];
            
            [self.navigationController popViewControllerAnimated:YES];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
    }];
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat contentViewX = kMargin16;
    CGFloat contentViewY = kNavigationBarHeight + kMargin16;
    CGFloat contentViewW = self.view.width - kMargin16*2;
    CGFloat contentViewH = kScaleWidth(115);
    self.contentView.frame = CGRectMake(contentViewX, contentViewY, contentViewW, contentViewH);
    
    
    CGFloat photoViewX = contentViewX;
    CGFloat photoViewY = self.contentView.bottom;
    CGFloat photoViewW = contentViewW;
    CGFloat photoViewH = kScaleWidth(123);
    self.qyParm_photoView.frame = CGRectMake(photoViewX, photoViewY, photoViewW, photoViewH);


    CGFloat contactViewX = contentViewX;
    CGFloat contactViewY = self.qyParm_photoView.bottom + kScaleWidth(10);
    CGFloat contactViewW = contentViewW;
    CGFloat contactViewH = kScaleWidth(48);
    self.qyParm_contactView.frame = CGRectMake(contactViewX, contactViewY, contactViewW, contactViewH);
    
    self.qyParm_contactView.layer.cornerRadius = 12;

    [self.contentView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:12];
    [self.qyParm_photoView qyFunc_cornerByRoundingCorners:UIRectCornerBottomLeft | UIRectCornerBottomRight cornerRadius:12];

    CGFloat submitButtonX = kScaleWidth(35);
    CGFloat submitButtonW = (self.view.width - submitButtonX * 2);
    CGFloat submitButtonH = kScaleWidth(35);
    CGFloat submitButtonY = self.view.height - submitButtonH - kScaleWidth(50) - kSafeAreaBottomHeight;
    self.qyParm_submitButton.frame = CGRectMake(submitButtonX, submitButtonY, submitButtonW, submitButtonH);
    [self.qyParm_submitButton qyFunc_cornerAllCornersWithCornerRadius:submitButtonH * 0.5];
}

@end
