
#import "QYCLA_XZEditTextVC.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_XZCerVoiceView.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHUploadFileTool.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_SkillModel.h"
#import "LEEAlert.h"
#import "QYCLA_Loading.h"
#import "QYCLA_YZEUploadProcessTool.h"

@interface XZSkillCoverView : UIView

@property (strong, nonatomic) NSMutableArray <UIImageView *> *imgs;

@property (copy, nonatomic) void(^cilkAction)(NSInteger index);

@end

@implementation XZSkillCoverView

- (instancetype)init {
if (self == [super init]) {
    [self initUI];
}
    return self;
}

- (void)initUI {
    
    UILabel *leftLab = [UILabel new];
    leftLab.text = @"上传技能图";
    leftLab.textColor = kTitleColor222;
    leftLab.font = kGlobelRegularFont(14);
    [self addSubview:leftLab];
    
    [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kMargin16);
    }];
    
    
    NSArray *arr = @[@[@"示例图",@""],@[@"上传图片",@"点击进行替换"]];
    [arr enumerateObjectsUsingBlock:^(NSArray *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UIImageView *skillImg = [[UIImageView alloc] init];
        skillImg.tag = idx;
        skillImg.contentMode = UIViewContentModeCenter;
        if (idx == 1) {
            skillImg.image = kIMAGEMake(kHMD("camera"));

        }
        skillImg.backgroundColor = kLineColor;
        skillImg.userInteractionEnabled = true;
        [skillImg addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UITapGestureRecognizer *sender) {
            
            if (self.cilkAction) {
                self.cilkAction(sender.view.tag);
            }
            
        }]];
        [self addSubview:skillImg];
        kCornerViewBorderRadius(skillImg, kScaleWidth(6), 0, [UIColor clearColor]);
        
        UILabel *leftLab = [UILabel new];
        leftLab.numberOfLines = 0;
        leftLab.textAlignment = NSTextAlignmentCenter;
        leftLab.text = [NSString stringWithFormat:@"%@\n%@",obj.firstObject,obj.lastObject];
        leftLab.textColor = kTitleColor666;
        leftLab.font = kGlobelRegularFont(12);
        [self addSubview:leftLab];
        
        [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(skillImg);
            make.top.equalTo(skillImg.mas_bottom).offset(kScaleWidth(12));
            make.width.equalTo(skillImg);
        }];
        
        [self.imgs addObject:skillImg];
    }];
    
    
    [self.imgs mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:kScaleWidth(11) leadSpacing:kMargin16 tailSpacing:kMargin16];
    [self.imgs mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(80));
        make.top.equalTo(leftLab.mas_bottom).offset(kMargin16);
    }];
}

- (NSMutableArray<UIImageView *> *)imgs {
    if (!_imgs) {
        _imgs = @[].mutableCopy;
    }
    return _imgs;
}

@end



@interface QYCLA_XZEditTextVC ()

@property (strong, nonatomic) UITextView *textView;

@property (strong, nonatomic) UILabel *qyParm_placeLabel;

@property (strong, nonatomic) QYCLA_XZCerVoiceView *qyParm_voiceView;

@property (copy, nonatomic) NSString *qyParm_vicoeUrl;

@property (copy, nonatomic) NSString *screenshot;

@property (copy, nonatomic) NSString *time;

@property (strong, nonatomic) UIButton *saveBtn;

@property (copy, nonatomic) XZSkillMangerModel *skillModel;

@property (strong, nonatomic) UIScrollView *scrollView;

@property (strong, nonatomic) XZSkillCoverView *btView;

@property (strong, nonatomic) UIImageView *skillImg;



@end

@implementation QYCLA_XZEditTextVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    
    [self initData];
}



- (void)initData {
    // 无法编辑
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/myTechnician") pamameters:@{kHMD("technician_id") : _qyParm_skill_Id} qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        
        
        XZSkillMangerModel *model = [XZSkillMangerModel yy_modelWithDictionary:data];
        
        NSMutableArray *fix = [NSMutableArray arrayWithArray:model.skill_tags];
        model.skill_tags = fix;
        
        self.qyParm_voiceView.qyParm_skillModel = model;
        
        self.qyParm_vicoeUrl = model.technician_voice_intro;
        self.time = model.technician_voice_duration;
        self.gk_navTitle = model.skill_name;
        
        [self.saveBtn setTitle:model.technician_update_status forState:(UIControlStateNormal)];
        
        self.screenshot = model.technician_screenshot;
        
        [self.skillImg qyFunc_setImageWithUrl:self.screenshot];
        
        if (model.technician_cover.isNotBlank) {
            
            self.btView.imgs.firstObject.contentMode = UIViewContentModeScaleAspectFill;
            self.btView.imgs.lastObject.contentMode = UIViewContentModeScaleAspectFill;
            
            [self.btView.imgs.firstObject qyFunc_setImageWithUrl:model.technician_cover];
            [self.btView.imgs.lastObject qyFunc_setImageWithUrl:model.technician_screenshot];
        }
        
        if (!model.isEdit) {
            self.scrollView.userInteractionEnabled = false;
        }
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            NSInteger iconWH = model.technician_screenshot.isNotBlank ?kScaleWidth(136):0;
            
            [self.qyParm_voiceView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(self.qyParm_voiceView.top2View.bottom + kScaleWidth(100));
            }];
            
            CGSize btnSize = CGSizeMake(kScaleWidth(240), kScaleWidth(40));
            
            
            [self.btView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.height.offset(iconWH);
            }];
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                self.saveBtn.frame = CGRectMake((kWidth - btnSize.width)*0.5, self.qyParm_voiceView.top2View.bottom + kScaleWidth(20), btnSize.width, btnSize.height);
                
                self.scrollView.contentSize = CGSizeMake(kWidth, self.qyParm_voiceView.bottom);
            });
            
            
            
        });
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
}

- (void)back {
    
    
    NSString *info = @"";


    
    
    if (![self.qyParm_vicoeUrl isEqualToString:self.qyParm_voiceView.qyParm_skillModel.technician_voice_intro] && ![self.qyParm_voiceView.textView.text isEqualToString:self.qyParm_voiceView.qyParm_skillModel.technician_intro]) {
        info = @"您已修改了语音介绍和文字介绍，返回将不会保存";
    }else if (![self.qyParm_vicoeUrl isEqualToString:self.qyParm_voiceView.qyParm_skillModel.technician_voice_intro]) {
        info = @"您已修改了语音介绍，返回将不会保存";
    } else if (![self.qyParm_voiceView.textView.text isEqualToString:self.qyParm_voiceView.qyParm_skillModel.technician_intro]) {
        info = @"您已修改了文字介绍，返回将不会保存";
    } else if (![self.qyParm_voiceView.nSkill_textView.text isEqualToString:self.qyParm_voiceView.qyParm_skillModel.technician_service_info]) {
        info = @"您已修改了服务描述，返回将不会保存";
    }
    if (info.isNotBlank) {
        
        [LEEAlert alert].config
        .LeeAddTitle(^(UILabel *label) {
            
            label.text = @"温馨提示";
            if (@available(iOS 13.0, *)) {
                label.textColor = [UIColor secondaryLabelColor];
            } else {
                label.textColor = [UIColor darkGrayColor];
            }
            
            label.textAlignment = NSTextAlignmentLeft;
        })
        .LeeAddContent(^(UILabel *label) {
            
            label.text = info;
            
            label.textColor = [[UIColor redColor] colorWithAlphaComponent:0.5f];
            
            label.textAlignment = NSTextAlignmentLeft;
        })
        .LeeCancelAction(@"取消", ^{
            [self.navigationController popViewControllerAnimated:YES];
        })
        .LeeAction (@"保存一下^_^", ^{
            [self saveData];
        })
        .LeeShow();
    } else {
        [self.navigationController popViewControllerAnimated:YES];
    }
}

- (void)saveData {
    
    if ([self.saveBtn.currentTitle isEqualToString:@"审核中"]) return;
    
    if (self.qyParm_voiceView.tag1View.ffPF_selectTags.count < 3) {
        [Toast showTipsViewWithString:@"至少选择三个陪伴标签"];
        return;
    }
    
    NSString *info = self.qyParm_voiceView.textView.text;
    
    NSMutableDictionary *pamameters = @{}.mutableCopy;
    pamameters[kHMD("tags")] = [self.qyParm_voiceView.tag1View.ffPF_selectTags componentsJoinedByString:@","];


    
    pamameters[kHMD("intro")] = info;
    
    pamameters[kHMD("voice")] = self.qyParm_vicoeUrl;


    
    pamameters[kHMD("voice_duration")] = self.time;
    
    pamameters[kHMD("technician_id")] = self.qyParm_skill_Id;
    
    pamameters[kHMD("screenshot")] = self.screenshot;
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/updateTechnician") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {
        
        [Toast showTipsViewWithString:@"保存成功~"];
        [self.saveBtn setTitle:@"审核中" forState:(UIControlStateNormal)];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
    
}

- (void)setupUI {
    
    MJWeakSelf;
    self.view.backgroundColor = kLineColor;
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.equalTo(self.view);
    }];
    [scrollView addSubview:self.qyParm_voiceView];
    
    XZSkillCoverView *btView = [[XZSkillCoverView alloc] init];
    btView.backgroundColor = [UIColor whiteColor];
    [scrollView addSubview:btView];
    btView.cilkAction = ^(NSInteger index) {
        if(index == 1) [weakSelf loadPhoto];
    };
    self.btView = btView;
    
    [btView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.scrollView);
        make.left.offset(kMargin16);
        make.width.offset(kWidth - kMargin16*2);
        make.height.offset(kScaleWidth(198));
    }];
    
    
    self.qyParm_vicoeUrl = self.qyParm_voiceView.qyParm_skillModel.technician_voice_intro;
    self.time = self.qyParm_voiceView.qyParm_skillModel.technician_voice_duration;
    
    self.qyParm_voiceView.qyParm_endRecording = ^(int duration, NSString * _Nonnull voicePath) {
        
        kWeakObj(self);
        NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:voicePath];
        
        [[QYCLA_CZHUploadFileTool shareInstance] qyFunc_asyncUploadFileWithFilePath:amrFilePath type:CZHUploadFileAudio qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            
            kStrongObj(self);
            self.qyParm_vicoeUrl = qyParm_urlString;
            self.time = @(duration).stringValue;
            self.qyParm_voiceView.qyParm_vicoeView.hidden = NO;
            [self.qyParm_voiceView.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:@(duration).stringValue isPlaying:NO];
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        } progressHandler:^(CGFloat progress) {
            
        } showLoading:YES];
        
    };
    [self.qyParm_voiceView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.btView.mas_bottom).offset(kMargin16);;
        make.width.left.equalTo(self.view);
        make.height.offset(kScaleWidth(400));
    }];
    
    
    UIButton *btn = [[UIButton alloc] init];
    [btn setTitle:@"保存" forState:(UIControlStateNormal)];
    [btn setTitleColor:kWhiteColor forState:(UIControlStateNormal)];
    btn.titleLabel.font = kGlobelMediumFont(14);
    btn.backgroundColor = kThemeColor;
    [btn addTarget:self action:@selector(saveData) forControlEvents:(UIControlEventTouchUpInside)];
    kCornerViewBorderRadius(btn, kScaleWidth(20), 0, [UIColor whiteColor]);
    [self.qyParm_voiceView addSubview:btn];
    
    
    self.saveBtn = btn;
    
    
    
    
    
    kCornerViewBorderRadius(btView, kScaleWidth(12), 0, [UIColor clearColor]);
    
}


-(void)didChange:(NSNotification *)notification
{
    NSString  * nsTextContent=self.textView.text;
    self.qyParm_placeLabel.hidden = nsTextContent.length != 0 ? YES : NO;
}


- (QYCLA_XZCerVoiceView *)qyParm_voiceView {
    if (!_qyParm_voiceView) {
        _qyParm_voiceView = [QYCLA_XZCerVoiceView lgf];
    }
    return _qyParm_voiceView;
}

-(void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}



- (void)loadPhoto {
    
    self.maxImagesCount = 1;
    
    self.allowCrop = YES;
    CGSize ratio = CGSizeMake(kWidth, kScaleWidth(200)) ;
    float y = (kHeight - ratio.height)/2;
    float x = (kWidth - ratio.width)/2;
    self.cropRect = CGRectMake(x, y, ratio.width, ratio.height);
    
    self.allowPickingVideo = NO;
    self.allowPickingImage = YES;
    self.uploadByself = YES;
    self.allowTakePicture = YES;
    
    MJWeakSelf;
    
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        
        [QYCLA_YZEUploadProcessTool qyParm_uploadFileWithFilePath:url type:CZHUploadFilePhoto qySucHandler:^(NSString * _Nonnull qyParm_urlString) {
            
            weakSelf.screenshot = qyParm_urlString;
            [weakSelf.btView.imgs.lastObject qyFunc_setImageWithUrl:qyParm_urlString];
            weakSelf.btView.imgs.lastObject.contentMode = UIViewContentModeScaleAspectFill;
            
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
            
            
        } qyFiaHandler:^{
            [[QYCLA_Loading shareInstance] qyFunc_hideLoading];
        }];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } progressHandler:^(CGFloat progress) {
        
    }];
    
}

- (UIView *)listView {
    return self.view;
}

@end



