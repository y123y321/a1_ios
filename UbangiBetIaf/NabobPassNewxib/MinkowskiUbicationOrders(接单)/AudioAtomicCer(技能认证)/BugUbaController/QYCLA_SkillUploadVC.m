
#import "QYCLA_SkillUploadVC.h"
#import "QYCLA_XZSkillCerView.h"
#import "WSkillHomeModel.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_YZEUploadProcessTool.h"
#import "QYCLA_Loading.h"
#import "QYCLA_XZCerVoiceView.h"
#import "QYCLA_CZHFileManager.h"


#import "QYCLA_XZSkillCerMainVC.h"
#import "QYCLA_XZSkillManagementVC.h"
#import "TZImagePickerController.h"


@interface QYCLA_SkillUploadVC ()<XZSkillCerViewDelegate,TZImagePickerControllerDelegate>

@property (strong, nonatomic) QYCLA_XZSkillCerView *qyParm_cerView;

@property (strong, nonatomic) QYCLA_SkillModel *qyParm_updateModel;

@property (assign, nonatomic) BOOL qyParm_isUpdateIcon;

@end

@implementation QYCLA_SkillUploadVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    
    [self initDataSource];
    
    
    
}


- (void)initDataSource {
    
    _qyParm_updateModel = [[QYCLA_SkillModel alloc] init];
    
    self.gk_navTitle = self.model.skill_name;
    
    self.qyParm_cerView.qyParm_skillModel = [XZSkillDetailModel yy_modelWithJSON:[self.model yy_modelToJSONString]];
    
    self.gk_navLeftBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(backAction) resourceImage:[UIImage backNavBlackStr]];

    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.25 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        NSInteger index = [self.qyParm_cerView.qyParm_skillModel.skill_image_required_flg isEqualToString:@"Y"] ? kScaleWidth(130) : 0;



        [self.qyParm_cerView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(self.qyParm_cerView.qyParm_voicePlayView.top2View.bottom + kScaleWidth(220) + index);
        }];
    });
    
}

- (void)backAction {
    
    NSArray* tempVCA = [self.navigationController viewControllers];
    for(UIViewController *tempVC in tempVCA)
    {
        if([tempVC isKindOfClass:[QYCLA_XZSkillCerMainVC class]] || [tempVC isKindOfClass:[QYCLA_XZSkillManagementVC class]])
        {
            [self.navigationController popToViewController:tempVC animated:true];
            return;
        }
    }
    
    [self.navigationController popViewControllerAnimated:true];
}

- (void)setupUI {
    
    self.view.backgroundColor = kLineColor;
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.showsHorizontalScrollIndicator = false;
    scrollView.showsVerticalScrollIndicator = false;
    [self.view addSubview:scrollView];
    
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    
    
    MJWeakSelf;
    QYCLA_XZSkillCerView *qyParm_cerView = [QYCLA_XZSkillCerView lgf];
    qyParm_cerView.delegate = self;
    qyParm_cerView.backgroundColor = kBackgroundColor;
    qyParm_cerView.qyParm_endRecording = ^(int duration, NSString * _Nonnull voicePath) {
        [weakSelf updateVicoeTime:@(duration).stringValue path:voicePath];
    };
    [scrollView addSubview:qyParm_cerView];
    _qyParm_cerView = qyParm_cerView;
    
    
    [qyParm_cerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(scrollView);
        make.width.equalTo(self.view);
        make.height.offset(kScaleWidth(2000));
    }];
    
    
  
    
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
        
        [self qyFunc_CershowImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [[QYCLA_Loading shareInstance] qyFunc_showLoading];
            [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:url type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
                kStrongObj(self);
                [imgBtn sd_setBackgroundImageWithURL:[NSURL URLWithString:qyParm_urlString] forState:(UIControlStateNormal)];
                if (type == 0) {
                    self.qyParm_updateModel.screenshot = qyParm_urlString;
                } else {
                    self.qyParm_updateModel.cover = qyParm_urlString;
                    [imgBtn setImage:[UIImage new] forState:(UIControlStateNormal)];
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
        
    }  else {
        self.qyParm_updateModel.intro = self.qyParm_cerView.qyParm_voicePlayView.textView.text;
        self.qyParm_updateModel.skill_id = self.model.skill_id;
        self.qyParm_updateModel.service_info = self.qyParm_cerView.qyParm_voicePlayView.nSkill_textView.text;
        
        [QYCLA_BuriedPointTool insertData:kHMD("apply_submit_information")];


        
        if (![self IF]) return;
        
        self.qyParm_updateModel.tags = [_qyParm_cerView.qyParm_voicePlayView.tag1View.ffPF_selectTags componentsJoinedByString:@","];



        
        [self updateData];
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

//    [qyParm_dict setValue:[QYCLA_UserDefaults qyFunc_getUserModel].teamp1 forKey:kHMD("wx_number")];
//
//    [qyParm_dict setValue:[QYCLA_UserDefaults qyFunc_getUserModel].teamp2 forKey:kHMD("apply_desc")];

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/addTechnician") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        [Toast showTipsViewWithString:@"资料提交成功，请等待审核"];
        
//        [QYCLA_UserDefaults qyFunc_getUserModel].teamp1 = @"";
//        [QYCLA_UserDefaults qyFunc_getUserModel].teamp2 = @"";
//
//
//        [QYCLA_UserDefaults qyFunc_storeUserModel:[QYCLA_UserDefaults qyFunc_getUserModel]];
        
        
        [self backAction];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [QYCLA_MGJRouter openURL:kHMD("xz_/shenheWancheng")];

        });
        
    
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

-(BOOL)IF{
    [self.view endEditing:YES];
    BOOL  Y = YES;
    
    if (!_qyParm_updateModel.screenshot.isNotBlank && [self.model.skill_image_required_flg isEqualToString:@"Y"]) {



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
    
    if (_qyParm_updateModel.intro.length < 10) {
        [Toast showTipsViewWithString:@"个人签名最少填写10字以上的内容"];
        return NO;
    }
    
    if (_qyParm_cerView.qyParm_voicePlayView.tag1View.ffPF_selectTags.count < 3) {
        [Toast showTipsViewWithString:@"至少选择三个陪伴标签"];
        return NO;
    }
    
    return Y;
}


- (void)keyboardWillShow:(NSNotification *)notification
{
    NSDictionary *userInfo = [notification userInfo];
    NSValue *value = [userInfo objectForKey:UIKeyboardFrameBeginUserInfoKey];
    CGRect keyboardRect = [value CGRectValue];
    int height = keyboardRect.size.height;
    
    
    [UIView animateWithDuration:0.3 animations:^{
        [self.qyParm_cerView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.top.offset(-(height*0.7));
        }];
        [self.view layoutIfNeeded];
    }];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
    NSDictionary *userInfo = [notification userInfo];
    NSValue *value = [userInfo objectForKey:UIKeyboardFrameEndUserInfoKey];
    CGRect keyboardRect = [value CGRectValue];
    int height = keyboardRect.size.height;
    
  
    
    [UIView animateWithDuration:0.3 animations:^{
        [self.qyParm_cerView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.view);
        }];
        [self.view layoutIfNeeded];
    }];
}


@end
