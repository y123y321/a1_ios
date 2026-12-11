
#import "QYCLA_PerfectVC.h"
#import "QYCLA_AddPhotoModel.h"
#import "QYCLA_NewAddPhotoView.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_NewAddVoiceController.h"

#import "QYCLA_StringSeletdView.h"
#import "QYCLA_AllSkillVC.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_TimbrePopView.h"
#import "QYCLA_EditSignatureView.h"
#import "QYCLA_EditNiknameView.h"

@interface QYCLA_PerfectVC ()

@property (strong, nonatomic) UIScrollView *scrollView;
@property (strong, nonatomic) QYCLA_NewAddPhotoView *photot1;
@property (strong, nonatomic) QYCLA_NewAddPhotoView *photot2;
@property (strong, nonatomic) QYCLA_YZESkillSharingVoiceView *qyParm_voicePlayView;

@property (strong, nonatomic) NSMutableArray<UITextField *> *rightFileds;

@end

@implementation QYCLA_PerfectVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kLineColor;
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back) resourceImage:[UIImage backNavBlackStr]];;
    self.gk_navLeftBarButtonItem = backItem;
    self.gk_navTitle = @"完善资料";
    
    [self setupUI];
    
    [self initData];
}

- (void)setupUI {
    
   
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [self.view addSubview:scrollView];
    _scrollView = scrollView;
    
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.bottom.right.equalTo(self.view);
    }];
    
    MJWeakSelf;
    
    NSArray *arr1 = @[@[@"上传头像",@"（同步个人资料头像）"],@[@"上传照片",@"（至少上传1张照片哦~）"]];
    
    __block UIView *fristView = nil;
    [arr1 enumerateObjectsUsingBlock:^(NSArray *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UIView *btView = [[UIView alloc] init];
        [scrollView addSubview:btView];
        
        [btView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(170));
            if (idx == 0) {
                make.top.offset(kMargin16);
            } else {
                make.top.equalTo(fristView.mas_bottom).offset(kMargin16);
            }
            make.left.offset(kMargin16);
            make.width.offset(kWidth - kMargin16*2);
        }];
        
        UILabel *tipLab = [[UILabel alloc] init];
        tipLab.text = obj.firstObject;
        tipLab.textColor = kTitleColor222;
        tipLab.font = kGlobelRegularFont(14);
        [btView addSubview:tipLab];
        
        [tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.offset(kMargin16);
        }];
        
        UILabel *tipLab1 = [[UILabel alloc] init];
        tipLab1.text = obj.lastObject;
        tipLab1.textColor = kTitleColor999;
        tipLab1.font = kGlobelRegularFont(12);
        [btView addSubview:tipLab1];
        
        [tipLab1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(tipLab.mas_right);
            make.centerY.equalTo(tipLab);
        }];
        
        QYCLA_NewAddPhotoView *photoView = [[QYCLA_NewAddPhotoView alloc]init];
        photoView.maxCount = idx == 0 ? 1 : 9;
        photoView.isShowDel = idx==0?false : true;
        photoView.isAddAllShow = true;
        photoView.isFront = true;
        photoView.isPhotoChange = true;
        photoView.APhotots = @[];
        [btView addSubview:photoView];
        
        [photoView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(tipLab.mas_bottom).offset(kMargin16);
            make.left.offset(kMargin16);
            make.right.bottom.offset(-kMargin16);
        }];
        
        if (idx == 0) {
            self.photot1 = photoView;
        } else {
            self.photot2 = photoView;
        }
        
        btView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        btView.layer.cornerRadius = 12;
        btView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
        btView.layer.shadowOffset = CGSizeMake(0,0);
        btView.layer.shadowOpacity = 1;
        btView.layer.shadowRadius = 4;
        
        fristView = btView;
    }];
    
    
    NSArray *arr = @[@[@"昵称",@"个性签名",@"音色"]];
//                     ,@"声音签名"],@[@"微信号",@"申请原因"]];
    
    
    __block UIView *sendView = nil;
    [arr enumerateObjectsUsingBlock:^(NSArray *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        
        UIView *btView = [[UIView alloc] init];
        btView.backgroundColor = [UIColor whiteColor];
        [scrollView addSubview:btView];
        
        [btView mas_makeConstraints:^(MASConstraintMaker *make) {
            if (idx == 0) {
                make.top.equalTo(fristView.mas_bottom).offset(kMargin16);
            } else {
                make.top.equalTo(sendView.mas_bottom).offset(kMargin16);
            }
            make.left.offset(kMargin16);
            make.width.offset(kWidth - kMargin16*2);
            make.height.offset(kScaleWidth(52) *obj.count);
        }];
        
        [obj enumerateObjectsUsingBlock:^(NSString *leftTitle, NSUInteger index, BOOL * _Nonnull stop) {
            
            UIView *ctView = [[UIView alloc] init];
            ctView.tag = idx == 1 ? 10+index : index;
            [btView addSubview:ctView];
            
            NSMutableAttributedString *redString = [[NSMutableAttributedString alloc] initWithString:leftTitle];
            redString.yy_color = kTitleColor222;
            
            NSMutableAttributedString *redString1 = [[NSMutableAttributedString alloc] initWithString:@"*"];


            redString1.yy_color= kRed2Color;
            
            redString.yy_font = kGlobelRegularFont(14);
            [redString appendAttributedString:redString1];
            
            
            
            UILabel *leftLab = [[UILabel alloc] init];
            leftLab.attributedText = redString;
            [ctView addSubview:leftLab];
            [leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.equalTo(ctView);
                make.left.offset(kMargin16);
            }];
            
            UIImageView *imgView = nil;
            
            UIView *lineView = [[UIView alloc] init];
            lineView.hidden = ((idx == 0 && index == 2) || (idx == 1 && index == 1));
            lineView.backgroundColor = kLineColor;
            [ctView addSubview:lineView];
            
            [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.offset(kMargin16);
                make.right.offset(-kMargin16);
                make.bottom.equalTo(ctView);
                make.height.offset(1);
            }];
            
            
            if (!(idx == 0 && index == 1)) {
                imgView = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("skill_rightImg"))];

                [ctView addSubview:imgView];
                [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.centerY.equalTo(ctView);
                    make.right.equalTo(ctView).offset(-kMargin16);
                }];
            }
            
            if (idx == 0 && index == 3) {
                _qyParm_voicePlayView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(63), kScaleWidth(18))];
                _qyParm_voicePlayView.hidden = true;
                [ctView addSubview:_qyParm_voicePlayView];
                
                [_qyParm_voicePlayView mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.size.mas_equalTo(_qyParm_voicePlayView.size);
                    make.centerY.equalTo(ctView);
                    make.right.equalTo(imgView.mas_left).offset(-3);
                }];
                
                
            }
            
            
            
            
            
            UITextField *field = [[UITextField alloc] init];
            field.font = kGlobelRegularFont(12);
            field.textColor = kTitleColor999;
            field.textAlignment = NSTextAlignmentRight;
            [ctView addSubview:field];
            
            if (idx == 0 || (idx == 1 && index == 1)) {
                field.userInteractionEnabled = false;
                
                [ctView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(UITapGestureRecognizer *sender) {
                    [weakSelf cilkAciton:sender.view.tag];
                }]];
                
            }
            
            [field mas_makeConstraints:^(MASConstraintMaker *make) {
                if (imgView) {
                    make.right.equalTo(imgView.mas_left).offset(-3);
                } else {
                    make.right.offset(-kMargin16);
                }
                make.centerY.height.equalTo(ctView);
                make.width.equalTo(ctView).multipliedBy(0.65);
            }];
            
            [self.rightFileds addObject:field];
            
            
        }];
        
        [btView.subviews mas_distributeViewsAlongAxis:(MASAxisTypeVertical) withFixedItemLength:kScaleWidth(52) leadSpacing:0 tailSpacing:0];
        [btView.subviews mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.equalTo(btView);
        }];
        
        
        
        btView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        btView.layer.cornerRadius = 12;
        btView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
        btView.layer.shadowOffset = CGSizeMake(0,0);
        btView.layer.shadowOpacity = 1;
        btView.layer.shadowRadius = 4;
        
        sendView = btView;
        
    }];
    
    UIButton *saveBtn = [[UIButton alloc] init];
    [saveBtn setTitle:@"下一步" forState:(UIControlStateNormal)];
    saveBtn.titleLabel.font = kGlobelMediumFont(14);
    saveBtn.backgroundColor = kThemeColor;
    [saveBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [saveBtn addTarget:self action:@selector(nextAction) forControlEvents:(UIControlEventTouchUpInside)];
    [self.scrollView addSubview:saveBtn];
    
    [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.top.equalTo(sendView.mas_bottom).offset(kScaleWidth(45));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(240), kScaleWidth(40)));
    }];
    
    kCornerViewBorderRadius(saveBtn, kScaleWidth(20), 0, [UIColor clearColor]);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.scrollView.contentSize = CGSizeMake(kWidth, saveBtn.bottom + kSafeAreaBottomHeight + kMargin16);
        
    });
    
    
    _photot1.addAction = ^{
        [weakSelf qyFunc_tapType:0];
    };
    _photot2.addAction = ^{
        [weakSelf qyFunc_tapType:1];
    };
    
    _photot2.deleteAction = ^(NSInteger index, id  _Nonnull model) {
        
        QYCLA_AddPhotoModel *pModel = model;
        [weakSelf delPhotoId:pModel.photo_wall_id];
    };
    
}

- (void)initData {
    
    self.rightFileds[2].text = [QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/images") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        
        NSArray *list = [data valueForKey:@"list"];

        
        QYCLA_AddPhotoModel *model = [QYCLA_AddPhotoModel new];
        model.photo_wall_images = [QYCLA_UserDefaults qyFunc_getUserModel].user_avatar;
        
        self.photot1.APhotots = @[model];
        self.photot2.APhotots = [NSArray yy_modelArrayWithClass:[QYCLA_AddPhotoModel class] json:list.yy_modelToJSONString];
        
        self.qyParm_voicePlayView.hidden = ![data[kHMD("user_voice_intro")] isNotBlank];

        
        self.rightFileds[0].text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
        self.rightFileds[1].text = data[kHMD("user_intro")];


//        self.rightFileds[3].placeholder = @"点击录制~";
//        self.rightFileds[3].hidden = !self.qyParm_voicePlayView.hidden;
        
        if ([data[kHMD("user_voice_intro")] isNotBlank]) {

            [self.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:data[kHMD("user_voice_intro")] voiceDuration:data[kHMD("user_voice_intro_duration")] isPlaying:false];

        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
    
    
}


- (void)qyFunc_tapType:(NSInteger)type {
    
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        
        if (type == 0) {
            [self eiliao_setUpdateAvatarWithUrl:url];
        } else {
            [self addAlbumWithUrl:url];
        }
    }];
    
}

- (void)eiliao_setUpdateAvatarWithUrl:(NSString *)url {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_avatar"] = url;

    
    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        
        QYCLA_AddPhotoModel *model = [QYCLA_AddPhotoModel new];
        model.photo_wall_images = url;
        self.photot1.RPhotots = @[model];
    }];
    
}

- (void)addAlbumWithUrl:(NSString *)url {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("image_url")] = url;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/addImage") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];


        
        QYCLA_AddPhotoModel *model = [QYCLA_AddPhotoModel qyFunc_modelWithJson:data];
        
        self.photot2.APhotots = @[model];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)delPhotoId:(NSString *)photoId {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("image_ids")] = photoId;
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/deleteImage") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)cilkAciton:(NSInteger)tag {
    MJWeakSelf;
    
    [self.qyParm_voicePlayView qyFunc_pauseVoice];
    if (tag == 2) {
        [QYCLA_CommonRequestManager qyFunc_getSelectInfoWithParameters:@{@"type":kHMD("user_sound_type")} qySucHandler:^(NSArray * _Nonnull responseObject) {
            QYCLA_TimbrePopView *view = [[QYCLA_TimbrePopView alloc]init:true];;
            [view setSelectData:responseObject];
            view.cilkAction = ^{
                weakSelf.rightFileds[2].text = [QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type;
            };
            [view presentInView:nil];
        }];
    } else if (tag == 3) {
        
        QYCLA_NewAddVoiceController *vc = [QYCLA_NewAddVoiceController new];
        vc.type = YZEEditVoiceSignatureControllerTypeSkill;
        vc.qyParm_voiceSkillHandler = ^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
            weakSelf.rightFileds[3].hidden = true;
            [weakSelf.qyParm_voicePlayView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:@(qyParm_recordDuration).stringValue isPlaying:false];
        };
        [self.navigationController pushViewController:vc animated:true];
        
    } else if (tag == 1) {
        QYCLA_EditSignatureView *view = [QYCLA_EditSignatureView new];
        MJWeakSelf
        [view setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[kHMD("user_intro")] = qyParm_str;

            [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
                weakSelf.rightFileds[1].text = qyParm_str;
            } otherHandler:^{
            }];
            
        }];
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];
    } else if (tag == 0) {
        
        QYCLA_EditNiknameView *view = [QYCLA_EditNiknameView new];
        MJWeakSelf
        [view setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
            
            NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
            parameters[@"user_nickname"] = qyParm_str;

            [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
                weakSelf.rightFileds[0].text = qyParm_str;
            }otherHandler:^{
            }];
            
        }];
        [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];
    } else if (tag == 11) {
        QYCLA_StringSeletdView *view = [QYCLA_StringSeletdView new];
        view.arr = [[QYCLA_UserDefaults qyFunc_getUserModel].apply_desc componentsSeparatedByString:@","];


        view.cilkAction = ^(NSString * _Nonnull text) {
            weakSelf.rightFileds[5].text = text;
        };
        [view presentInView:nil];
    }
    
    
}

- (void)nextAction {
    
    if (self.photot2.photos.count < 1) {
        [Toast showTipsViewWithString:@"至少上传1张照片哦~"];
        return;
    } else if (!self.rightFileds[1].text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入个性签名"];
        return;
    } else if (![QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type.isNotBlank) {
        [Toast showTipsViewWithString:@"请选择你的音色"];
        return;
    }
    
//    else if (!self.rightFileds[3].hidden) {
//        [Toast showTipsViewWithString:@"请录入你的声音"];
//        return;
//    } else if (!self.rightFileds[4].text.isNotBlank) {
//        [Toast showTipsViewWithString:@"请输入微信号"];
//        return;
//    } else if (!self.rightFileds[5].text.isNotBlank) {
//        [Toast showTipsViewWithString:@"请输入申请原因"];
//        return;
//    }
    
    [self.qyParm_voicePlayView qyFunc_pauseVoice];
    
//    QYCLA_UserModel *userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
//    userModel.teamp1 = self.rightFileds[4].text;
//
//    userModel.teamp2 = self.rightFileds[5].text;
//    [QYCLA_UserDefaults qyFunc_storeUserModel:userModel];
    
    
    QYCLA_AllSkillVC *vc = [QYCLA_AllSkillVC new];
    vc.qyParm_isCer = @"certification";
    vc.qyParm_isFullScreen = true;
    vc.titleName =  @"技能管理";
    [self.navigationController pushViewController:vc animated:true];
    
}


- (void)back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.qyParm_voicePlayView qyFunc_pauseVoice];
}

- (NSMutableArray *)rightFileds {
    if (!_rightFileds) {
        _rightFileds = @[].mutableCopy;
    }
    return _rightFileds;
}

@end
