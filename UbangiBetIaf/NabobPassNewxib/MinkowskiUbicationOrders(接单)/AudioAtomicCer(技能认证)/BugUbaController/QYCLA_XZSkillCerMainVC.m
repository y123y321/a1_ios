
#import "QYCLA_XZSkillCerMainVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_XZSkillCerView.h"
#import "QYCLA_EditVoiceSignatureController.h"
#import "TZImagePickerController.h"
#import "QYCLA_XZBaseHeaderView.h"
#import "QYCLA_XZCerReviewTypeView.h"
#import "QYCLA_YZEUploadProcessTool.h"
#import "QYCLA_Loading.h"
#import "LEEAlert.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_XZSkillSegmentView.h"
#import "QYCLA_XZCerVoiceView.h"
#import "QYCLA_WebBaseView.h"
#import "QYCLA_SkillUploadVC.h"

@interface QYCLA_XZSkillCerMainVC ()<XZSkillCerViewDelegate,UIScrollViewDelegate,UIGestureRecognizerDelegate> {
    NSInteger wh;
}

@property (strong, nonatomic) UIScrollView *scrollView;

@property (strong, nonatomic) QYCLA_XZBaseHeaderView *qyParm_headerView;

@property (strong, nonatomic) QYCLA_XZSkillCerView *qyParm_cerView;

@property (strong, nonatomic) QYCLA_WebBaseView *webView;

@property (strong, nonatomic) UIView *btView;

@property (assign, nonatomic) NSInteger index;
@property (assign, nonatomic) BOOL qyParm_isUpdateIcon;
@property (assign, nonatomic) BOOL qyParm_isUpdateData;

@property (strong, nonatomic) QYCLA_SkillModel *qyParm_updateModel;

@property (strong, nonatomic) QYCLA_XZSkillSegmentView *qyParm_segmentView;


@property (strong, nonatomic) QYCLA_SkillUploadVC *uploadVC;

@property (assign, nonatomic) BOOL isRenameCer;

@end

@implementation QYCLA_XZSkillCerMainVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    wh = kWidth;
    
    if ([_qyParm_skillModel.certification_flg isEqualToString:@"C"]) {


        
        self.gk_navTitle = @"审核中";
        self.view.backgroundColor = kLineColor;
        QYCLA_XZCerReviewTypeView *reviewView = [[QYCLA_XZCerReviewTypeView alloc] init];
        reviewView.qyParm_skillModel = _qyParm_skillModel;
        reviewView.qyParm_cilkSender.hidden = YES;
        [self.view addSubview:reviewView];
        
        kWeakSelf
        reviewView.qyParm_callBack = ^{
            [weakSelf.navigationController popToRootViewControllerAnimated:true];
        };
        
        [reviewView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kMargin16);
            make.left.right.equalTo(self.view);
            make.bottom.offset(-kMargin16);
        }];
        
        [QYCLA_BuriedPointTool insertData:kHMD("apply_under_review")];
        
        
        return;
    }
    
    [self setup_UI];
    
    [self setupNav];
    
    
    
    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/shenheWancheng") toHandler:^(NSDictionary *routerParameters) {

        
        [weakSelf.scrollView setContentOffset:CGPointMake(wh*2, 0)];
        [weakSelf.scrollView setBackgroundColor:[UIColor clearColor]];
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        
        
        if ([[QYCLA_UserDefaults qyFunc_getUserModel].technician_check_flg isEqualToString:@"Y"] && !_model) {


            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.scrollView setContentOffset:CGPointMake(wh*2, 0)];
                [weakSelf.scrollView setBackgroundColor:[UIColor clearColor]];
                [QYCLA_BuriedPointTool insertData:kHMD("apply_under_review")];
                
            });
        }
        
    });
    
    
    if (self.model) {
        [self.webView.webView loadHTMLString:self.html5String baseURL:nil];
    }
    
}



- (void)setup_UI {
    
    self.gk_navTitle = @"技能管理";
    
    _qyParm_updateModel = [[QYCLA_SkillModel alloc] init];
    
    self.view.backgroundColor = kLineColor;
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.height.offset(kScaleWidth(93));
    }];
    
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_qyParm_headerView.mas_bottom).offset(kScaleWidth(24));
        make.left.right.equalTo(self.view);
        make.bottom.offset(0);
    }];
    
    kWeakObj(self);
    
    
    _uploadVC = [[QYCLA_SkillUploadVC alloc] init];
    _uploadVC.model = self.model;
    [self.scrollView addSubview:self.btView];
    [self.scrollView addSubview:_uploadVC.view];
    
    
    
    QYCLA_XZCerReviewTypeView *reviewView = [[QYCLA_XZCerReviewTypeView alloc] init];
    reviewView.qyParm_skillModel = _qyParm_skillModel;
    reviewView.qyParm_callBack = ^{
        kStrongObj(self);
        [self.navigationController popToRootViewControllerAnimated:YES];
    };
    [self.scrollView addSubview:reviewView];
    
    [self.scrollView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
    [self.scrollView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(self.scrollView);
        make.width.offset(kWidth);
    }];
    
    kCornerViewBorderRadius(self.scrollView, kScaleWidth(12), 0, [UIColor clearColor]);
}

- (void)setupNav {
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back) resourceImage:[UIImage backNavBlackStr]];;
    
    self.gk_navLeftBarButtonItem = backItem;
}

- (void)back {
    [self.qyParm_cerView.qyParm_voicePlayView.qyParm_voicePlayView qyFunc_pauseVoice];
    
    if (_index == 0) {
        
        
        
        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"信息未完善，如果退出信息将不做保留，是否确认退出？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            [self.navigationController popViewControllerAnimated:YES];
        }];
        
        
        
    } else if (_index == 1) {
        [self.scrollView setContentOffset:CGPointMake(0, 0) animated:YES];
    } else {
        [self.navigationController popToRootViewControllerAnimated:YES];
    }
}

- (void)qyFunc_didClickActionType:(NSInteger)type imgBtn:(UIButton *)imgBtn {
    
    kWeakObj(self);
    if (type == 0 || type == 3) {
        
        self.maxImagesCount = 1;
        
        
        self.allowCrop = YES;
        CGSize ratio = type == 0 ? CGSizeMake(kWidth, kScaleWidth(200)) : CGSizeMake(kScaleWidth(kWidth-30), kWidth);
        float y = (kHeight - ratio.height)/2;
        float x = (kWidth - ratio.width)/2;
        self.cropRect = CGRectMake(x, y, ratio.width, ratio.height);
        self.allowPickingVideo = NO;
        self.allowPickingImage = YES;
        self.uploadByself = YES;
        self.allowTakePicture = YES;
        
        [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [[QYCLA_Loading shareInstance] qyFunc_showLoading];
            [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:url type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
                kStrongObj(self);
                [imgBtn sd_setBackgroundImageWithURL:[NSURL URLWithString:qyParm_urlString] forState:(UIControlStateNormal)];
                if (type == 0) {
                    self.qyParm_updateModel.screenshot = qyParm_urlString;
                } else {
                    self.qyParm_updateModel.cover = qyParm_urlString;
                    [imgBtn setImage:[UIImage new] forState:(UIControlStateNormal)];
                    self.qyParm_isUpdateIcon = YES;
                }
                [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            } qyFiaHandler:^{
                [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            }];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        } progressHandler:^(CGFloat progress) {
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        }];
        
    } else if (type == 1) {
        QYCLA_EditVoiceSignatureController *vc = [[QYCLA_EditVoiceSignatureController alloc] init];
        vc.type = YZEEditVoiceSignatureControllerTypeSkill;
        vc.qyParm_voiceSkillHandler = ^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
            kStrongObj(self);
            self.qyParm_updateModel.voice = qyParm_urlString;
            self.qyParm_updateModel.voice_duration = @(qyParm_recordDuration).stringValue;
            self.qyParm_cerView.qyParm_vicoeView.hidden = NO;
            [self.qyParm_cerView.qyParm_voicePlayView.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:@(qyParm_recordDuration).stringValue isPlaying:NO];
            self.qyParm_cerView.qyParm_vicoeLabel.hidden = YES;
        };
        [self.navigationController pushViewController:vc animated:YES];
    } else if (type == 100) {
        
        self.qyParm_segmentView.dataArr = [self.qyParm_skillModel.skill_subtitle componentsSeparatedByString:@","];


        
        
        LEEAlert.actionsheet.config.
        LeeHeaderColor([UIColor clearColor]).
        LeeCustomView(self.qyParm_segmentView).
        LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0))
        .
        LeeHeaderColor([UIColor clearColor])
        .LeeActionSheetBottomMargin(0.0f)
        .LeeActionSheetBackgroundColor([UIColor whiteColor])
        .LeeCornerRadius(6.0f).
        LeeMaxWidth(kWidth).
        LeeShow();
        
    } else {
        self.qyParm_updateModel.intro = self.qyParm_cerView.qyParm_voicePlayView.textView.text;
        self.qyParm_updateModel.skill_id = self.qyParm_skillModel.skill_id;
        self.qyParm_updateModel.service_info = self.qyParm_cerView.qyParm_voicePlayView.nSkill_textView.text;
        if ([self IF]) {
            [self.scrollView setContentOffset:CGPointMake(kWidth, 0) animated:YES];
        }
    }
    
}

- (void)updateData {
    
    NSData *jsonData = [[_qyParm_updateModel yy_modelToJSONString] dataUsingEncoding:NSUTF8StringEncoding];
    NSError *err;
    NSDictionary *dic = [NSJSONSerialization JSONObjectWithData:jsonData options:NSJSONReadingMutableContainers error:&err];
    NSMutableDictionary *qyParm_dict = [NSMutableDictionary dictionaryWithDictionary:dic];
    [qyParm_dict removeObjectForKey:@"h"];


    
    
    [qyParm_dict removeObjectForKey:kHMD("isSeleted")];
    
    [qyParm_dict setValue:qyParm_dict[kHMD("technician_id")] forKey:kHMD("skill_id")];
    
    [qyParm_dict removeObjectForKey:kHMD("technician_id")];
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/addTechnician") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {
        
        
        kLog(@"%@",responseObject);
        self.qyParm_isUpdateData = YES;
        [Toast showTipsViewWithString:@"资料提交成功，请等待审核"];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
}

- (void)updateVicoeTime:(NSString *)time path:(NSString *)path {
    
    kWeakObj(self);
    NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:path];
    
    [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
        
        kStrongObj(self);
        self.qyParm_updateModel.voice = qyParm_urlString;
        self.qyParm_updateModel.voice_duration = time;
        self.qyParm_cerView.qyParm_voicePlayView.qyParm_vicoeView.hidden = NO;
        [self.qyParm_cerView.qyParm_voicePlayView.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:time isPlaying:NO];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } progressHandler:^(CGFloat progress) {
        
    } showLoading:YES];
    
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    _index = scrollView.contentOffset.x/wh;
    
    [_qyParm_headerView setIndex:_index];
}

-(BOOL)IF{
    [self.view endEditing:YES];
    BOOL  Y = YES;
    
    if (self.qyParm_skillModel.skill_subtitle.isNotBlank && !self.qyParm_updateModel.subtitle.isNotBlank) {
        [Toast showTipsViewWithString:@"请选择您的段位"];
        return NO;
    }
    
    if (!_qyParm_updateModel.screenshot.isNotBlank) {
        [Toast showTipsViewWithString:@"请先上传技能图"];
        return NO;
    }
    if (!_qyParm_updateModel.voice.isNotBlank) {
        [Toast showTipsViewWithString:@"请录制语音"];
        return NO;
    }
    
    if (!_qyParm_updateModel.intro.isNotBlank) {
        [Toast showTipsViewWithString:@"请写段文字介绍一下你自己"];
        return NO;
    }
    
    if (_qyParm_updateModel.intro.length < 20) {
        [Toast showTipsViewWithString:@"个人签名最少填写20字以上的内容"];
        return NO;
    }
    
    if (!_qyParm_updateModel.service_info.isNotBlank) {
        [Toast showTipsViewWithString:@"请写段文字介绍一下你的服务"];
        return NO;
    }
    
    if (_qyParm_updateModel.service_info.length < 1) {
        [Toast showTipsViewWithString:@"服务描述最少填写1个字以上的内容"];
        return NO;
    }
    
    
    if (self.qyParm_skillModel.skill_subtitle.isNotBlank) {
        if (!_qyParm_updateModel.subtitle.isNotBlank) {
            [Toast showTipsViewWithString:@"请选择段位"];
            return NO;
        }
    }
    return Y;
}

- (void)viewWillAppear:(BOOL)animated {
    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
    [self.view addGestureRecognizer:pan];
}

- (UIScrollView *)scrollView {
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc] init];
        _scrollView.pagingEnabled = YES;
        _scrollView.delegate = self;
        _scrollView.scrollEnabled = NO;
        _scrollView.backgroundColor = kBackgroundColor;
        [self.view addSubview:_scrollView];
    }
    return _scrollView;
}

- (QYCLA_XZBaseHeaderView *)qyParm_headerView {
    if (!_qyParm_headerView) {
        _qyParm_headerView = [[QYCLA_XZBaseHeaderView alloc] initWithTitleArr:@[@"技能认证",@"修改封面",@"官方审核"] withType:XZBaseHeaderViewTypeNewSkill];
        [self.view addSubview:_qyParm_headerView];
        _qyParm_headerView.layer.cornerRadius = kScaleWidth(12);
        _qyParm_headerView.layer.masksToBounds = YES;
    }
    return _qyParm_headerView;
}

- (QYCLA_XZSkillSegmentView *)qyParm_segmentView {
    if (!_qyParm_segmentView) {
        MJWeakSelf;
        _qyParm_segmentView = [[QYCLA_XZSkillSegmentView alloc] init];
        _qyParm_segmentView.qyParm_cilkAction = ^(NSString * _Nonnull dw) {
            weakSelf.qyParm_cerView.qyParm_fixLabel.text = dw;
            weakSelf.qyParm_updateModel.subtitle = dw;
        };
    }
    return _qyParm_segmentView;
}

- (QYCLA_WebBaseView *)webView {
    if (!_webView) {
        _webView = [[QYCLA_WebBaseView alloc] init];
        
        [_webView viewWithTag:9999].hidden = true;
    }
    return _webView;
}

- (UIView *)btView {
    if (!_btView) {
        _btView = [[UIView alloc] init];
        
        UIView *ctView = [[UIView alloc] init];
        ctView.backgroundColor = [UIColor whiteColor];
        [ctView addSubview:self.webView];
        [_btView addSubview:ctView];
        
        
        [ctView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(_btView);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.height.equalTo(_btView).multipliedBy(0.7);
        }];
        
        [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(8);
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.bottom.offset(-8);
        }];
        
        UIButton *saveBtn = [[UIButton alloc] init];
        [saveBtn setTitle:@"已了解，继续申请" forState:(UIControlStateNormal)];
        saveBtn.titleLabel.font = kGlobelMediumFont(14);
        saveBtn.backgroundColor = kThemeColor;
        [saveBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
        [saveBtn addTarget:self action:@selector(nextAction) forControlEvents:(UIControlEventTouchUpInside)];
        [_btView addSubview:saveBtn];
        
        [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(_btView);
            make.top.equalTo(self.webView.mas_bottom).offset(kScaleWidth(40));
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
        }];
        
        kCornerViewBorderRadius(ctView, kScaleWidth(12), 0, [UIColor clearColor]);
        
        kCornerViewBorderRadius(saveBtn, kScaleWidth(20), 0, [UIColor clearColor]);
    }
    return _btView;
}

- (void)nextAction {
    [self.scrollView setContentOffset:CGPointMake(wh, 0) animated:true];
    [self.scrollView setBackgroundColor:[UIColor clearColor]];
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification{
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    
    CGFloat transformY = keyboardFrame.origin.y - self.view.frame.size.height;
    
    [UIView animateWithDuration:duration animations:^{
        self.qyParm_cerView.top = transformY;
    }];
}
- (void)keyboardDidHide:(NSNotification *)notification{
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    [UIView animateWithDuration:duration animations:^{
        self.qyParm_cerView.top = 0;
    }];
}



- (void)dealloc {
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}

@end
