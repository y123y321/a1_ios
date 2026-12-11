
#import "QYCLA_MineEditDataController.h"
#import "QYCLA_CZHAddressPickerView.h"
#import "QYCLA_CZHDatePickerView.h"
#import "QYCLA_NewAddVoiceController.h"
#import "QYCLA_AvatarDecorationDetailController.h"
#import "QYCLA_EidtProfessionController.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_EditAlbumController.h"
#import "QYCLA_EditAlbumModel.h"
#import "QYCLA_EditNiknameView.h"
#import "QYCLA_EditSignatureView.h"
#import "QYCLA_EditNiknameView.h"


#import "WHC_AutoLayout.h"
#import "QYCLA_TimbrePopView.h"


@interface QYCLA_MineEditDataController ()
@property (nonatomic, strong) QYCLA_UserDetailModel *qyParm_userDetailModel;

@property(nonatomic, weak) UIImageView *userBtn;
@end

@implementation QYCLA_MineEditDataController

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
}

- (void)viewDidLoad {
    
    self.qyParm_userDetailModel = [QYCLA_UserDefaults qyFunc_getUserDetailModel];
    
    [super viewDidLoad];
    self.gk_navTitle = @"编辑资料";
    
    [self qyFunc_getData];
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth,kScaleWidth(70))];
    view.backgroundColor = kLineColor;
    
    UIImageView *but = [UIImageView new];
    but.backgroundColor = [UIColor whiteColor];
    but.contentMode = UIViewContentModeScaleAspectFill;
    self.userBtn = but;
    but.userInteractionEnabled = true;
    MJWeakSelf
    [but addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf qyFunc_editAvatarWithItem:but];
    }]];
    [view addSubview:but];
    
    [but qyFunc_setImageUserWithUrl:weakSelf.qyParm_userDetailModel.user_avatar];
  

    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("homepage_edit_changeicon"))];
    img.tag = 777238;
    [view addSubview:img];
    but.whc_Size(kScaleWidth(100), kScaleWidth(100)).whc_CenterX(0).whc_TopSpace(kScaleWidth(10));
    img.whc_BottomSpaceEqualView(but).whc_Size(kScaleWidth(90), kScaleWidth(27)).whc_CenterX(0);
    kCornerViewBorderRadius(but, kScaleWidth(50), 0, [UIColor clearColor]);
    self.tableView.tableHeaderView = view;
    self.tableView.backgroundColor = kLineColor;
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavigationBarHeight);
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("uid")] = [QYCLA_UserDefaults qyFunc_getUserModel].user_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOSelfUserDetailInfo pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        QYCLA_UserDetailModel *userDetailmodel = [QYCLA_UserDetailModel qyFunc_modelWithJson:data];
        [QYCLA_UserDefaults qyFunc_storeUserDetailModel:userDetailmodel];
        
        self.qyParm_userDetailModel = userDetailmodel;
        [self qyFunc_setUpItems];
        
        [self qyFunc_getStstus];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:NO];
    
}

- (void)qyFunc_getStstus{
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/avatarCertification") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSString *certification_url = [data valueForKey:kHMD("certification_url")];
        NSString *qyParm_check_flg = [data valueForKey:kHMD("check_flg")];
        NSString *check_remark = [data valueForKey:kHMD("check_remark")];
        UIImageView *img1 = [self.userBtn.superview viewWithTag:777238];
        if ([qyParm_check_flg isEqualToString:@"C"]) {
            [self.userBtn qyFunc_setImageWithUrl:certification_url];
            img1.image = kIMAGEMake(kHMD("homepage_edit_shenheiz"));
        } else {
            img1.image = kIMAGEMake(kHMD("homepage_edit_changeicon"));
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}


- (void)qyFunc_setUpItems {
    
    
    [self.dataSourceArray removeAllObjects];
    
    kWeakObj(self);
    
    QYCLA_AvatarBaseModel *avatar = [QYCLA_AvatarBaseModel qyFunc_itemWithTitle:@"头像"];
    avatar.avatar = self.qyParm_userDetailModel.user_avatar;
    QYCLA_AvatarBaseLayout *qyParm_avatarLayout = [[QYCLA_AvatarBaseLayout alloc] init];
    [qyParm_avatarLayout qyFunc_setLayoutWithModel:avatar];
    
    avatar.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_editAvatarWithItem:self.userBtn];
    };
    
    
    QYCLA_SettingBaseModel *qyParm_signature = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"签名"];
    qyParm_signature.detail = self.qyParm_userDetailModel.user_intro.isNotBlank ? [self.qyParm_userDetailModel.user_intro qyFunc_returnMaxLengthStr:16] : @"编辑签名，展示我的独特态度";
    QYCLA_SettingBaseLayout *qyParm_signatureLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [qyParm_signatureLayout qyFunc_setLayoutWithModel:qyParm_signature];
    
    qyParm_signature.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        
        [self qyFunc_editSignatureWithItem:item indexPath:indexPath qyParm_signatureLayout:qyParm_signatureLayout];
    };
    
    
    QYCLA_AlbumModel *album = [QYCLA_AlbumModel qyFunc_itemWithTitle:@"空间背景墙"];
    album.showArrow = false;
    album.alnumArray = self.qyParm_userDetailModel.images;
    QYCLA_AlbumLayout *albumLayout = [[QYCLA_AlbumLayout alloc] init];
    [albumLayout qyFunc_setLayoutWithModel:album];
    
    album.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        
        [self qyFunc_editAlbumWithItem:item indexPath:indexPath albumLayout:albumLayout];
    };
    
    
    QYCLA_VoiceSignatureModel *qyParm_voice = [QYCLA_VoiceSignatureModel qyFunc_itemWithTitle:@"声音"];
    qyParm_voice.duration = self.qyParm_userDetailModel.user_voice_intro_duration;
    qyParm_voice.voiceSignature = self.qyParm_userDetailModel.user_voice_intro;
    qyParm_voice.detail = @"暂无声音签名，点击录制";
    
    QYCLA_VoiceSignatureLayout *voiceLayout = [[QYCLA_VoiceSignatureLayout alloc] init];
    [voiceLayout qyFunc_setLayoutWithModel:qyParm_voice];
    
    qyParm_voice.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_editVoiceSignatureWithItem:item indexPath:indexPath voiceSignatureLayout:voiceLayout];
    };
    
    
    QYCLA_SettingBaseModel *nickname = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"昵称" showArrow:YES];
    nickname.detail = self.qyParm_userDetailModel.user_nickname.isNotBlank ? self.qyParm_userDetailModel.user_nickname : @"编辑昵称";
    QYCLA_SettingBaseLayout *qyParm_nicknameLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [qyParm_nicknameLayout qyFunc_setLayoutWithModel:nickname];
    
    nickname.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_editNicknameWithItem:item indexPath:indexPath qyParm_nicknameLayout:qyParm_nicknameLayout];
    };
    
    
    
    QYCLA_SettingBaseModel *gender = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"性别" canClick:NO showArrow:NO];
    gender.showArrow = self.qyParm_userDetailModel.gender_type == YZEUserGenderUnset;
    gender.detail = [self.qyParm_userDetailModel.user_gender qyFunc_returnSexWithUserGender];
    QYCLA_SettingBaseLayout *genderLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [genderLayout qyFunc_setLayoutWithModel:gender];
    
    
    QYCLA_SettingBaseModel *birthday = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"生日"];
    birthday.detail = self.qyParm_userDetailModel.user_birth.isNotBlank ? self.qyParm_userDetailModel.user_birth : @"编辑生日";
    QYCLA_SettingBaseLayout *birthdayLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [birthdayLayout qyFunc_setLayoutWithModel:birthday];
    
    birthday.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_editBirthdayWithItem:item indexPath:indexPath birthdayLayout:birthdayLayout];
        
    };
    
    
    
    
    QYCLA_SettingBaseModel *city = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"城市"];
    city.detail = self.qyParm_userDetailModel.user_city.isNotBlank ? self.qyParm_userDetailModel.user_city : @"编辑城市";
    QYCLA_SettingBaseLayout *cityLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [cityLayout qyFunc_setLayoutWithModel:city];
    
    city.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        kStrongObj(self);
        [self qyFunc_editCityWithItem:item indexPath:indexPath cityLayout:cityLayout];
    };
    
    
    QYCLA_SettingBaseModel *ysModel = [QYCLA_SettingBaseModel qyFunc_itemWithTitle:@"音色"];
    ysModel.detail = [QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type;
    QYCLA_SettingBaseLayout *ysLayout = [[QYCLA_SettingBaseLayout alloc] init];
    [ysLayout qyFunc_setLayoutWithModel:ysModel];
    
    ysModel.operationBlock = ^(QYCLA_SettingBaseModel * _Nonnull item, NSIndexPath * _Nonnull indexPath) {
        [weakself qyFunc_showHWSelectView:true :item indexPath:indexPath];
    };
    
    
    QYCLA_SectionModel *section2 = [[QYCLA_SectionModel alloc] init];
    section2.items = @[qyParm_nicknameLayout, genderLayout, birthdayLayout, cityLayout,voiceLayout,qyParm_signatureLayout,ysLayout];
    QYCLA_SectionModel *section1 = [[QYCLA_SectionModel alloc] init];
    section1.items = @[qyParm_avatarLayout,albumLayout];
    section2.headHeight = kScaleWidth(16);

    [self.dataSourceArray addObject:section1];
    [self.dataSourceArray addObject:section2];
    
    [self.tableView reloadData];
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_SettingBaseCell *cell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[indexPath.section];
    QYCLA_SettingBaseLayout *baseLayout = sectionModels.items[indexPath.row];
    if ([baseLayout isKindOfClass:[QYCLA_AvatarBaseLayout class]]) {
        cell.contentView.hidden = true;
    }else{
        cell.contentView.hidden = false;
    }
    
    return cell;
}


- (void)qyFunc_editAvatarWithItem:(UIImageView *)but {
    QYCLA_ImagePickerController *pickerVC = (QYCLA_ImagePickerController *)[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    pickerVC.allowCrop = YES;
    pickerVC.allowPickingGif = NO;
    pickerVC.allowPickingVideo = NO;
    pickerVC.cropRect = CGRectMake(0, (kHeight-kWidth)/2, kWidth, kWidth);
    
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_showPhotoAlertWithCameraHandler:^{
        [pickerVC qyFunc_takePhotoWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [weakSelf setUrlWithBtn:url :but];
        }];
    } albumHandler:^{
        [pickerVC qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            [weakSelf setUrlWithBtn:url :but];
        }];
    }];

    
    
}

- (void)setUrlWithBtn:(NSString *)url :(UIImageView *)but {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
     parameters[@"user_avatar"] = url;


    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        weakSelf.qyParm_userDetailModel.user_avatar = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_avatar;
        [but qyFunc_setImageWithUrl:weakSelf.qyParm_userDetailModel.user_avatar];
        [weakSelf qyFunc_getStstus];
    }];
}





- (void)qyFunc_editAvatarWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath qyParm_avatarLayout:(QYCLA_AvatarBaseLayout *)qyParm_avatarLayout {
    return;
    QYCLA_AvatarBaseModel *avatarModel = (QYCLA_AvatarBaseModel *)item;
    
    QYCLA_AvatarDecorationDetailController *editAvatar = [[QYCLA_AvatarDecorationDetailController alloc] init];
    [self.navigationController pushViewController:editAvatar animated:YES];
    kWeakObj(self);
    editAvatar.qyParm_avatarHandler = ^{
        kStrongObj(self);
        
        avatarModel.avatar = self.qyParm_userDetailModel.user_avatar = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_avatar;
        
        [qyParm_avatarLayout qyFunc_setLayoutWithModel:avatarModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
    };
    
}

- (void)qyFunc_editSignatureWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath qyParm_signatureLayout:(QYCLA_SettingBaseLayout *)qyParm_signatureLayout {
    
    QYCLA_SettingBaseModel *signatureModel = (QYCLA_SettingBaseModel *)item;
    
    QYCLA_EditSignatureView *view = [QYCLA_EditSignatureView new];
    MJWeakSelf
    [view setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("user_intro")] = qyParm_str;

        [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
            self.qyParm_userDetailModel.user_intro = qyParm_str;
           signatureModel.detail = [qyParm_str qyFunc_returnMaxLengthStr:16];
           [qyParm_signatureLayout qyFunc_setLayoutWithModel:signatureModel];
           [weakSelf.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];

        } otherHandler:^{
        }];

    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];

    
}


- (void)qyFunc_editNicknameWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath qyParm_nicknameLayout:(QYCLA_SettingBaseLayout *)qyParm_nicknameLayout {
    
    QYCLA_SettingBaseModel *nicknameModel = (QYCLA_SettingBaseModel *)item;
    
    QYCLA_EditNiknameView *view = [QYCLA_EditNiknameView new];
    MJWeakSelf
    [view setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"user_nickname"] = qyParm_str;

        [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
            nicknameModel.detail = self.qyParm_userDetailModel.user_nickname = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_nickname;
            
            [qyParm_nicknameLayout qyFunc_setLayoutWithModel:nicknameModel];
            [weakSelf.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        }otherHandler:^{
        }];


    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view];
}

- (void)qyFunc_editAlbumWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath albumLayout:(QYCLA_AlbumLayout *)albumLayout {
    
    QYCLA_EditAlbumController *editAlbum = [[QYCLA_EditAlbumController alloc] init];
    [self.navigationController pushViewController:editAlbum animated:YES];
    
     QYCLA_AlbumModel *albumModel = (QYCLA_AlbumModel *)item;
    
    kWeakObj(self);
    editAlbum.qyParm_updateHandler = ^(NSArray<QYCLA_EditAlbumModel *> * _Nonnull newestArray) {
        kStrongObj(self);
        
        QYCLA_UserDetailModel *newDetailModel = [QYCLA_UserDefaults qyFunc_getUserDetailModel];
        
        albumModel.alnumArray = self.qyParm_userDetailModel.images = newDetailModel.images;
       
        [albumLayout qyFunc_setLayoutWithModel:albumModel];
        
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
    };
    
}

- (void)qyFunc_editVoiceSignatureWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath voiceSignatureLayout:(QYCLA_VoiceSignatureLayout *)voiceSignatureLayout {
    
    QYCLA_VoiceSignatureModel *voiceSignatureModel = (QYCLA_VoiceSignatureModel *)item;
    
    QYCLA_NewAddVoiceController *editVoiceSignature = [[QYCLA_NewAddVoiceController alloc] init];
    [self.navigationController pushViewController:editVoiceSignature animated:YES];
    MJWeakSelf
    
    [editVoiceSignature setQyParm_voiceSkillHandler:^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
        voiceSignatureModel.duration = @(qyParm_recordDuration).stringValue;
        voiceSignatureModel.voiceSignature = qyParm_urlString;
        [voiceSignatureLayout qyFunc_setLayoutWithModel:voiceSignatureModel];
        [weakSelf.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    }];
}

- (void)qyFunc_editBirthdayWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath birthdayLayout:(QYCLA_SettingBaseLayout *)birthdayLayout {
    
    QYCLA_SettingBaseModel *birthday = (QYCLA_SettingBaseModel *)item;
    
    kWeakObj(self);
    [QYCLA_CZHDatePickerView sharePickerViewWithCurrentDate:[QYCLA_UserDefaults qyFunc_getUserModel].user_birth DateBlock:^(NSString *dateString, NSString *zodiac) {
        kStrongObj(self);
        
        if ([dateString isEqualToString:self.qyParm_userDetailModel.user_birth]) {
            return ;
        }
  
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("user_birth")] = dateString;

        parameters[@"user_constellation"] = zodiac;
        
        [self qyFunc_updateUserModelWithParameters:parameters qySucHandler:^{
            
            self.qyParm_userDetailModel.user_constellation = zodiac;
            
            birthday.detail = self.qyParm_userDetailModel.user_birth = dateString;
            [birthdayLayout qyFunc_setLayoutWithModel:birthday];
            [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
            
            
            
        }];
        
    }];
    
}

- (void)qyFunc_editProfessionWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath professionLayout:(QYCLA_SettingBaseLayout *)professionLayout {
    return;
    QYCLA_SettingBaseModel *professionModel = (QYCLA_SettingBaseModel *)item;
    
    QYCLA_EidtProfessionController *editProfession = [[QYCLA_EidtProfessionController alloc] init];
    [self.navigationController pushViewController:editProfession animated:YES];
    kWeakObj(self);
    editProfession.qyParm_selectHandler = ^{
        kStrongObj(self);
        professionModel.detail = self.qyParm_userDetailModel.user_profession = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_profession;
        [professionLayout qyFunc_setLayoutWithModel:professionModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        
    };
}


- (void)qyFunc_showHWSelectView:(BOOL)isSoundType :(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath{
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getSelectInfoWithParameters:@{@"type":isSoundType?kHMD("user_sound_type"):kHMD("user_profession")} qySucHandler:^(NSArray * _Nonnull responseObject) {
        QYCLA_TimbrePopView *view = [[QYCLA_TimbrePopView alloc]init:isSoundType];
        [view setSelectData:responseObject];
        view.cilkAction = ^{
            item.detail = isSoundType?[QYCLA_UserDefaults qyFunc_getUserModel].user_sound_type:[QYCLA_UserDefaults qyFunc_getUserModel].user_profession;
            if (!isSoundType) {
                QYCLA_SettingBaseModel *professionModel = (QYCLA_SettingBaseModel *)item;
                item.detail = weakSelf.qyParm_userDetailModel.user_profession = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_profession;
            }
            [weakSelf.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        };
        [view presentInView:nil];
    }];
}


- (void)qyFunc_editCityWithItem:(QYCLA_SettingBaseModel *)item indexPath:(NSIndexPath *)indexPath cityLayout:(QYCLA_SettingBaseLayout *)cityLayout {
    
    
    QYCLA_SettingBaseModel *cityModel = (QYCLA_SettingBaseModel *)item;
    
    kWeakObj(self);
    
    [QYCLA_CZHAddressPickerView cityPickerViewWithProvince:@"" city:self.qyParm_userDetailModel.user_city qyParm_cityBlock:^(NSString *province, NSString *city) {




        kStrongObj(self);
        
        if ([city isEqualToString:self.qyParm_userDetailModel.user_city]) {
            return ;
        }
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("user_city")] = city;

        
        [self qyFunc_updateUserModelWithParameters:parameters qySucHandler:^{
            
            cityModel.detail = self.qyParm_userDetailModel.user_city = city;
            [cityLayout qyFunc_setLayoutWithModel:cityModel];
            [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
            
            
        }];
        
    }];
    
}

- (void)qyFunc_updateUserModelWithParameters:(NSMutableDictionary *)parameters qySucHandler:(void (^)(void))qySucHandler {
    

    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parameters qySucHandler:^{
        
        if (qySucHandler) {
            qySucHandler();
        }
       
    }];
    
}


- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
         CGFloat radius = 10.f;
         cell.backgroundColor = UIColor.clearColor;
         CAShapeLayer *normalLayer = [[CAShapeLayer alloc] init];
         CAShapeLayer *selectLayer = [[CAShapeLayer alloc] init];
         CGRect bounds = CGRectInset(cell.bounds, 0, 0);
         NSInteger rowNum = [tableView numberOfRowsInSection:indexPath.section];
         UIBezierPath *bezierPath = nil;
      if (rowNum == 1) {
          bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                             byRoundingCorners:UIRectCornerAllCorners
                                                   cornerRadii:CGSizeMake(radius, radius)];
      } else {
          if (indexPath.row == 0) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerTopLeft|UIRectCornerTopRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
              
          } else if (indexPath.row == rowNum - 1) {
              bezierPath = [UIBezierPath bezierPathWithRoundedRect:bounds
                                                 byRoundingCorners:(UIRectCornerBottomLeft|UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(radius, radius)];
          } else {
              bezierPath = [UIBezierPath bezierPathWithRect:bounds];
          }
      }
      normalLayer.path = bezierPath.CGPath;
      selectLayer.path = bezierPath.CGPath;
      
      
      UIView *nomarBgView = [[UIView alloc] initWithFrame:bounds];
      normalLayer.fillColor = [UIColor whiteColor].CGColor;
      [nomarBgView.layer insertSublayer:normalLayer atIndex:0];
    nomarBgView.backgroundColor = kBackgroundColor;
      cell.backgroundView = nomarBgView;
      
}


@end
