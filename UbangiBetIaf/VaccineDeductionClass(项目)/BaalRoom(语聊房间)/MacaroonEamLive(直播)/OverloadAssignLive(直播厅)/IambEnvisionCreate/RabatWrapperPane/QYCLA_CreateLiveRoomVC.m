
#import "QYCLA_CreateLiveRoomVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GlobalSingletonModel.h"
#import "QYCLA_RoomBackgroundImageview.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomTool.h"


#import "QYCLA_LiveEditTitleView.h"
#import "QYCLA_LiveCreateMusicView.h"

#import "QYCLA_RoomSettingModel.h"

#import "UIViewController+Extension.h"

#import "QYCLA_LiveEditBgView.h"



@interface QYCLA_CreateLiveRoomVC ()<UICollectionViewDelegate,UICollectionViewDataSource>
@property (nonatomic, weak) QYCLA_RoomBackgroundImageview *qyParm_roomBgImg;

@property(nonatomic, weak) UIImageView *roomCoverImg;
@property(nonatomic, weak) UITextField *roomNameLab;

@property(nonatomic, strong) NSArray *qyParm_roomTagBtnArr;
@property(nonatomic, weak) UIScrollView *scrollView1;

@property(nonatomic, strong) NSArray *qyParm_roomBgBtnArr;

@property(nonatomic, weak) QYCLA_CustomButton *qyParm_titleEditBtn;
@property(nonatomic, weak) QYCLA_CustomButton *qyParm_musicEditBtn;

@property (nonatomic, strong) QYCLA_RoomSettingModel *model;

@property (nonatomic ,copy)NSString *qyParm_room_live_category_id;
@property (nonatomic ,copy)NSArray<NSString *> * qyParm_category_title_list;


@property (nonatomic ,copy)NSArray * bgModelArr;


@property (nonatomic ,copy)NSString *qyParm_music_path;
@end

@implementation QYCLA_CreateLiveRoomVC

- (void)viewDidLoad {
    [super viewDidLoad];
 
    [self eiliao_setUpNavigationBar];

    self.allowCrop = YES;
    self.allowPickingGif = NO;
    self.allowPickingVideo = NO;
    self.cropRect = CGRectMake(0, (kHeight-kWidth)/2, kWidth, kWidth);
    
    self.bgModelArr = @[];
    self.view.backgroundColor = [UIColor grayColor];
 
    [self setupUI];
    self.roomNameLab.text = @"起个有趣的标题吧～";
    
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_own_live_room_id.isNotBlank) {
        parameters[@"room_id"] = [QYCLA_UserDefaults qyFunc_getUserModel].user_own_live_room_id;
    }
    parameters[@"category"] = kHMD("live");
    parameters[kHMD("room_background")] = @"Y";
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCORoomSettingInfo pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];
        QYCLA_RoomSettingModel *model = [QYCLA_RoomSettingModel qyFunc_modelWithJson:data];
        weakSelf.model = model;
        [weakSelf refreshView];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}


- (void)refreshView {
    [self setBGArray:self.model.room_background_list];
    [[NSUserDefaults standardUserDefaults] setValue:[self.model.room_background_list yy_modelToJSONString] forKey:kHMD("k_live_bg_UD")];

    
    self.roomNameLab.text = self.model.room_name;
    if (self.model.room_notice_word.isNotBlank) {
        [self.qyParm_titleEditBtn setTitle:self.model.room_notice_word forState:UIControlStateNormal];
    }
    MJWeakSelf
    NSMutableArray *tagArr = [NSMutableArray array];
    __block CGFloat left = 34;
    [self.model.live_category enumerateObjectsUsingBlock:^(YZELiveSettingCategoryModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        UIButton *but = [UIButton new];
        but.tag = idx;
        [but addTarget:self action:@selector(clickTag:) forControlEvents:UIControlEventTouchUpInside];
        [but.titleLabel setFont:kGlobelRegularFont(12)];
        [but setTitle:obj.category_name forState:UIControlStateNormal];
        [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [weakSelf.scrollView1 addSubview:but];
        kCornerViewBorderRadius(but, kScaleWidth(12), 1, [UIColor whiteColor]);
        but.whc_LeftSpace(left).whc_CenterY(0).whc_Size(kScaleWidth(56),kScaleWidth(24));
        left += kScaleWidth(56+24);
        [tagArr addObject:but];
    }];
    self.qyParm_roomTagBtnArr = tagArr;
    [self.roomCoverImg qyFunc_setImageWithUrl:self.model.room_cover];
    
    [self.scrollView1 setContentSize:CGSizeMake(kScaleWidth(80*tagArr.count)+50, kScaleWidth(30))];
    if (tagArr.count > 0) {
        [self clickTag:tagArr[0]];
    }
}




- (void)touchRoomCoverImg {
    MJWeakSelf
    [self qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
        [weakSelf.roomCoverImg qyFunc_setImageWithUrl:url];
        weakSelf.model.room_cover = url;
    }];
}
- (void)startClick {
    if (self.roomNameLab.text.length == 0) {
        [self.roomNameLab becomeFirstResponder];
        return;
    }
    if (self.roomNameLab.text.length > 15) {
        [Toast showTipsViewWithString:@"房间标题不能多于15个字"];
        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("room_name")] = self.roomNameLab.text;

    parameters[kHMD("room_cover")] = self.model.room_cover;

    parameters[kHMD("room_background")] = self.model.room_background;

    parameters[kHMD("room_live_category_id")] = self.qyParm_room_live_category_id;


    parameters[@"room_notice_word"] = [self.qyParm_titleEditBtn.titleLabel.text isEqualToString:@"填写话题"]?@"":self.qyParm_titleEditBtn.titleLabel.text;
    

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/start") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSString *room_id = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_id"]];

        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_own_live_room_id = room_id;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
        
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:weakSelf inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                 if (weakSelf.qyParm_music_path.isNotBlank) {
                     NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                     parameters[kHMD("musicPath")] = weakSelf.qyParm_music_path;

                     [QYCLA_MGJRouter openURL:kHMD("LiveOpenMusic/:musicPath") withUserInfo:[parameters copy] completion:^(id result) {

                     }];
                 }
                [weakSelf qyFunc_removeViewControllerFromNavigationController:@[weakSelf]];
            });
        }];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:YES];
}





- (void)touchRandom {
    int qyParm_randm = arc4random() % self.qyParm_category_title_list.count;
    self.roomNameLab.text = self.qyParm_category_title_list[qyParm_randm];
}

- (void)touchMusic:(UIButton *)sender {
    MJWeakSelf
    QYCLA_LiveCreateMusicView *qyParm_editView = [[QYCLA_LiveCreateMusicView alloc] initWithFrame:self.view.bounds];
    if (![self.qyParm_musicEditBtn.titleLabel.text isEqualToString:@"选择音乐"]) {
        [qyParm_editView setReqParm:self.qyParm_musicEditBtn.titleLabel.text];
    }
    [qyParm_editView setClickSure2:^(NSString * _Nonnull qyParm_str, NSString * _Nonnull str2) {
        if (qyParm_str.isNotBlank && qyParm_str.length > 0) {
            weakSelf.qyParm_music_path = str2;
            [weakSelf.qyParm_musicEditBtn setTitle:qyParm_str forState:UIControlStateNormal];
            [weakSelf.qyParm_musicEditBtn setTitleColor:kRGBColor(0xffffff, 1) forState:UIControlStateNormal];
        }else{
            weakSelf.qyParm_music_path = @"";


            [weakSelf.qyParm_musicEditBtn setTitle:@"选择音乐" forState:UIControlStateNormal];
            [weakSelf.qyParm_musicEditBtn setTitleColor:kRGBColor(0xffffff, 0.8) forState:UIControlStateNormal];
        }

    }];
    [self.view addSubview:qyParm_editView];
}
- (void)touchTitle:(UIButton *)sender {
    MJWeakSelf
    QYCLA_LiveEditTitleView *qyParm_editView = [[QYCLA_LiveEditTitleView alloc] initWithFrame:self.view.bounds];
    if (![self.qyParm_titleEditBtn.titleLabel.text isEqualToString:@"填写话题"]) {
        [qyParm_editView setReqParm:self.qyParm_titleEditBtn.titleLabel.text];
    }
    [qyParm_editView setQyParm_clickSure:^(NSString * _Nonnull qyParm_str) {
        if (qyParm_str.isNotBlank && qyParm_str.length > 0) {
            [weakSelf.qyParm_titleEditBtn setTitle:qyParm_str forState:UIControlStateNormal];
            [weakSelf.qyParm_titleEditBtn setTitleColor:kRGBColor(0xffffff, 1) forState:UIControlStateNormal];
        }else{
            [weakSelf.qyParm_titleEditBtn setTitle:@"填写话题" forState:UIControlStateNormal];
            [weakSelf.qyParm_titleEditBtn setTitleColor:kRGBColor(0xffffff, 0.8) forState:UIControlStateNormal];
        }
    }];
    [self.view addSubview:qyParm_editView];
}
- (void)clickBg:(NSInteger)index {
//    for (UIButton *but in self.qyParm_roomBgBtnArr) {
//        but.layer.borderWidth = 0;
//    }
//    sender.layer.borderWidth = 1;

    QYCLA_RoomSettingBackgroundModel *model = [self.model.room_background_list ls_objectAtIndex:index];
    [self.qyParm_roomBgImg qyFunc_setBgImageWithUrl:model.room_background_url];
    self.model.room_background = model.room_background_id;
}

- (void)clickTag:(UIButton *)sender {
    for (UIButton *but in self.qyParm_roomTagBtnArr) {
        but.selected = false;
        [but setBackgroundColor:[UIColor clearColor]];
    }
    [sender setBackgroundColor:kRGBColor(0xFFFfFf, 0.2)];
    sender.selected = true;
    self.qyParm_room_live_category_id = self.model.live_category[sender.tag].category_id;
    self.qyParm_category_title_list = self.model.live_category[sender.tag].category_title_list;
}

- (void)touchLive {
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC: [[qyParm_YZLiveCerPtotocol qyFunc_returnWebUrl] stringByAppendingString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]];

}




- (void)setupUI {
    QYCLA_RoomBackgroundImageview *qyParm_roomBgImg = [QYCLA_RoomBackgroundImageview new];
    qyParm_roomBgImg.contentMode = UIViewContentModeScaleAspectFill;
    [self.view addSubview:qyParm_roomBgImg];
    self.qyParm_roomBgImg = qyParm_roomBgImg;
    [qyParm_roomBgImg whc_AutoSize:0 top:0 right:0 bottom:0];

    qyParm_roomBgImg.image = kIMAGEMake(kHMD("roomBg_NewTwo"));


    UIImageView *coverImg = [UIImageView new];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.view addSubview:coverImg];
    self.roomCoverImg = coverImg;
    [coverImg qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    kCornerViewBorderRadius(coverImg, 6, 0, [UIColor clearColor]);
    
    UIButton *editBtn = [UIButton new];
    [editBtn setBackgroundColor:kRGBColor(0x000000, 0.4)];
    [editBtn setImage:kIMAGEMake(kHMD("live_icon_editor")) forState:UIControlStateNormal];

    [self.view addSubview:editBtn];
    editBtn.whc_SizeEqualView(coverImg).whc_CenterToView(CGPointZero, coverImg);
    [editBtn addTarget:self action:@selector(touchRoomCoverImg) forControlEvents:UIControlEventTouchUpInside];
    kCornerViewBorderRadius(editBtn, 6, 0, [UIColor clearColor]);

    
    
    UITextField *qyParm_nameLab = [UITextField new];
    qyParm_nameLab.font = kRegularF14;
    qyParm_nameLab.textColor = [UIColor whiteColor];
    [self.view addSubview:qyParm_nameLab];
    self.roomNameLab = qyParm_nameLab;
    
    UIButton *randombut = [UIButton new];
    [randombut addTarget:self action:@selector(touchRandom) forControlEvents:UIControlEventTouchUpInside];
    [randombut.titleLabel setFont:kGlobelRegularFont(12)];
    [randombut setTitle:@"标题随机" forState:UIControlStateNormal];
    [randombut setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.view addSubview:randombut];
    kCornerViewBorderRadius(randombut, kScaleWidth(12), 1, [UIColor whiteColor]);
    

    
    
    UIScrollView *scrollVie1 = [UIScrollView new];
    [self.view addSubview:scrollVie1];
    scrollVie1.showsHorizontalScrollIndicator = false;
    self.scrollView1 = scrollVie1;
    
    NSArray *titarr = @[@"房间封面",@"房间标题",@"房间标签",@"房间话题",@"本期音乐",@"直播背景"];
    NSArray *titimgarr = @[kHMD("live_createimg_cover"),kHMD("live_createicon_title"),kHMD("live_icon_label"),kHMD("live_icon_topic"),kHMD("live_icon_music"),kHMD("live_icon_bg")];

    
    UIButton *but0 = [self returnTagBtn:titimgarr[0] title:titarr[0]];
    UIButton *but00 = [self returnTagBtn:titimgarr[1] title:titarr[1]];
    [self.view addSubview:but0];
    [self.view addSubview:but00];
    UIButton *but1 = [self returnTagBtn:titimgarr[2] title:titarr[2]];
    UIButton *but2 = [self returnTagBtn:titimgarr[3] title:titarr[3]];
    UIButton *but3 = [self returnTagBtn:titimgarr[4] title:titarr[4]];
    UIButton *but4 = [self returnTagBtn:titimgarr[5] title:titarr[5]];
    [self.view addSubview:but1];
    [self.view addSubview:but2];
    [self.view addSubview:but3];
    [self.view addSubview:but4];
    
    
    but0.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16 +kNavigationBarHeight).whc_Width(kScaleWidth(80)).whc_Height(kScaleWidth(77));
    coverImg.whc_LeftSpaceToView(14, but0).whc_CenterYToView(0, but0).whc_Size(kScaleWidth(77), kScaleWidth(77));

    but00.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(24), but0).whc_Width(kScaleWidth(80));
    randombut.whc_RightSpace(kMargin16).whc_CenterYToView(0, but00).whc_Size(kScaleWidth(70), kScaleWidth(24));
    qyParm_nameLab.whc_LeftSpaceToView(14, but00).whc_CenterYToView(0, but00).whc_RightSpaceToView(8, randombut).whc_HeightAuto();

    but1.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(35), but00).whc_Width(kScaleWidth(80));
    
    scrollVie1.whc_TopSpaceToView(kScaleWidth(8), but1).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(30));
    but2.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(35), scrollVie1).whc_WidthEqualView(but1);
    but3.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(35), but2).whc_WidthEqualView(but1);
    but4.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(35), but3).whc_WidthEqualView(but1);

    QYCLA_CustomButton *rightBtn1 = [[QYCLA_CustomButton alloc] init];
    rightBtn1.qyParm_customType = YZECustomTypeTitleLeftImageRightRight;
    rightBtn1.margin = kScaleWidth(6);
    [rightBtn1 setImage:kIMAGEMake(kHMD("live_icon_right")) forState:UIControlStateNormal];

    [rightBtn1 setTitle:@"填写话题" forState:UIControlStateNormal];
    [rightBtn1.titleLabel setTextAlignment:NSTextAlignmentRight];
    [rightBtn1 setTitleColor:kRGBColor(0xffffff, 0.8) forState:UIControlStateNormal];
    [rightBtn1.titleLabel setFont:kGlobelRegularFont(14)];
    [self.view addSubview:rightBtn1];
    self.qyParm_titleEditBtn = rightBtn1;
    QYCLA_CustomButton *rightBtn2 = [[QYCLA_CustomButton alloc] init];
    rightBtn2.qyParm_customType = YZECustomTypeTitleLeftImageRightRight;
    rightBtn2.margin = kScaleWidth(6);
    [rightBtn2 setImage:kIMAGEMake(kHMD("live_icon_right")) forState:UIControlStateNormal];

    [rightBtn2 setTitle:@"选择音乐" forState:UIControlStateNormal];
    [rightBtn2 setTitleColor:kRGBColor(0xffffff, 0.8) forState:UIControlStateNormal];
    [rightBtn2.titleLabel setFont:kGlobelRegularFont(14)];
    [self.view addSubview:rightBtn2];
    self.qyParm_musicEditBtn = rightBtn2;
    [rightBtn1 addTarget:self action:@selector(touchTitle:) forControlEvents:UIControlEventTouchUpInside];
    [rightBtn2 addTarget:self action:@selector(touchMusic:) forControlEvents:UIControlEventTouchUpInside];
    rightBtn1.whc_RightSpace(kMargin16).whc_CenterYToView(0, but2).whc_LeftSpaceToView(5, but2);
    rightBtn2.whc_RightSpace(kMargin16).whc_CenterYToView(0, but3).whc_LeftSpaceToView(5, but3);

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    layout.itemSize = CGSizeMake(kScaleWidth(82),kScaleWidth(100));
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    UICollectionView *collection = [[UICollectionView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kHeight -kNavigationBarHeight ) collectionViewLayout:layout];
    collection.showsHorizontalScrollIndicator = NO;
    collection.showsVerticalScrollIndicator = NO;
    [collection registerClass:[QYCLA_LiveEditBgCell class] forCellWithReuseIdentifier:@"QYCLA_LiveEditBgCell"];

    collection.contentInset = UIEdgeInsetsMake(0, 25, 0, 25);
    collection.delegate = self;
    collection.dataSource = self;
    collection.backgroundColor = [UIColor clearColor];
    [self.view addSubview:collection];
    collection.whc_TopSpaceToView(kScaleWidth(16), but4).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));
    collection.tag = 9999;

    
//    UIScrollView *scrollVie2 = [UIScrollView new];
//    [self.view addSubview:scrollVie2];
//    scrollVie2.showsHorizontalScrollIndicator = false;
//    scrollVie2.whc_TopSpaceToView(kScaleWidth(16), but4).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));
    
    
    UIButton *start = [UIButton new];
    [start setTitle:@"开始直播" forState:UIControlStateNormal];
//    [start setBackgroundColor:kThemeColor];
    [start.titleLabel setFont:kGlobelRegularFont(16)];
    [self.view addSubview:start];
    [start addTarget:self action:@selector(startClick) forControlEvents:UIControlEventTouchUpInside];
//    kCornerViewBorderRadius(start, 20, 0, [UIColor clearColor]);
    start.whc_BottomSpace(kScaleWidth(35)).whc_CenterX(0).whc_Size(270, 40);
    
    [start setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(270, 40)] forState:UIControlStateNormal];
    
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.bgModelArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_LiveEditBgCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"QYCLA_LiveEditBgCell" forIndexPath:indexPath];
    
    [cell setDataModel:self.bgModelArr[indexPath.row]];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    for (int i = 0; i <self.bgModelArr.count; i++) {
        QYCLA_RoomSettingBackgroundModel *model = self.bgModelArr[i];
        model.selected = @"N";
    }

    QYCLA_RoomSettingBackgroundModel *model = self.bgModelArr[indexPath.row];
    model.selected = @"Y";
    [collectionView reloadData];
    [self clickBg:indexPath.row];

}


- (void)setBGArray:(NSArray *)bgModelArr {
    self.bgModelArr = bgModelArr;
    UICollectionView *scrollVie2 = [self.view viewWithTag:9999];
    [scrollVie2 reloadData];
    
    
    NSInteger select = 0;
    for (int i = 0; i <bgModelArr.count; i++) {
        QYCLA_RoomSettingBackgroundModel *model = bgModelArr[i];
        if ([model.selected isEqualToString:@"Y"]) {
            select = i;
            break;
        }
    }
    
    [self clickBg:select];
}



- (UIButton *)returnTagBtn:(NSString *)imgName title:(NSString *)title {
    UIButton* btn = [UIButton new];
    [btn setImage:kIMAGEMake(imgName) forState:UIControlStateNormal];
    [btn setTitle:kstrForMat(@" ", title) forState:UIControlStateNormal];
    [btn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [btn.titleLabel setFont:kGlobelRegularFont(14)];
    return btn;
}

- (NSArray<NSString *> *)qyParm_category_title_list{
    if (!_qyParm_category_title_list) {
        _qyParm_category_title_list = @[];
    }
    return _qyParm_category_title_list;
}
- (NSArray *)qyParm_roomTagBtnArr{
    if (!_qyParm_roomTagBtnArr) {
        _qyParm_roomTagBtnArr = @[];
    }
    return _qyParm_roomTagBtnArr;
}

- (NSArray *)qyParm_roomBgBtnArr{
    if (!_qyParm_roomBgBtnArr) {
        _qyParm_roomBgBtnArr = @[];
    }
    return _qyParm_roomBgBtnArr;
}

- (void)eiliao_setUpNavigationBar {
    

    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_navTitle = @"开始直播";
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    
    
    if (![[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
        UIBarButtonItem *leftItem2 = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(touchLive) titleColor:[UIColor whiteColor] titleFont:kGlobelRegularFont(14) title:@"认证主播"];
        self.gk_navRightBarButtonItem = leftItem2;
    }
    
}






@end
