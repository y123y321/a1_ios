
#import "QYCLA_TaskMainVC.h"
#import "QYCLA_TaskCenterModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_IntegralDetailConttroller.h"
#import "QYCLA_TaskListBaseCell.h"


#import "QYCLA_NewAddVoiceController.h"
#import "QYCLA_EditAlbumController.h"
#import "QYCLA_BindPhoneController.h"
#import "QYCLA_UserCertificationController.h"
#import "HWPanModal.h"

#import "QYCLA_ShareView.h"
#import "QYCLA_MyCoinController.h"
#import "QYCLA_SignInBaseCell.h"
#import "QYCLA_SVGPas.h"

#import "QYCLA_SignedInModel.h"
#import "QYCLA_SignInGainView.h"
#import "LEEAlert.h"
#import "QYCLA_XZZoneBaseVC.h"

@interface QYCLA_TaskMainVC ()<UITableViewDelegate,UITableViewDataSource,YZETaskListBaseCellDelegate,UICollectionViewDataSource, UICollectionViewDelegate,SVGAPlayerDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property(nonatomic, strong) NSMutableArray *dataSourceArray0;


@property(nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, strong) NSMutableArray *dataSourceArray2;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) QYCLA_TaskCenterModel *qyParm_taskModel;

@property(nonatomic, weak) UILabel *scoreLab;

@property(nonatomic, strong) QYCLA_ShareView *qyParm_shareView;

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) QYCLA_SignedInModel *qyParm_signedInModel;
@property(nonatomic, strong) NSMutableArray *buttonArr;
@end

@implementation QYCLA_TaskMainVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.dataSourceArray = @[].mutableCopy;
    self.dataSourceArray2 = @[].mutableCopy;
    self.dataSourceArray0 = @[].mutableCopy;

    self.view.backgroundColor = kColor(0xffffff);
    self.gk_navTitle = @"任务中心";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;

    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_setUpView];

    [self qyFunc_getData];
}

- (void)qyFunc_setUpView {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("task_head")];

    [self.view addSubview:img1];
    img1.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(0).whc_HeightWidthRatio(0.67);

    QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
    img2.contentMode = UIViewContentModeScaleAspectFill;

    [self.view addSubview:img2];
    img2.whc_SizeWH(kScaleWidth(48)).whc_LeftSpace(kScaleWidth(24)).whc_TopSpace(kScaleWidth(28) + kNavigationBarHeight);
    kCornerViewBorderRadius(img2, kScaleWidth(24), 2, kWhiteColor);

    [img2 qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
    UILabel *lab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(12)];
    lab1.text = @"我的积分";
    [self.view addSubview:lab1];
    lab1.whc_TopSpaceEqualView(img2).whc_LeftSpaceToView(kScaleWidth(18), img2);
    
    UILabel *lab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelDINABoldFont(26)];
    self.scoreLab = lab2;
    lab2.text = @"0";

    [self.view addSubview:lab2];
    lab2.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(5, lab1);
    
    UIView *rightview = [UIView new];
    rightview.backgroundColor = kRGBColor(0xffffff, 0.2);
    rightview.layer.cornerRadius = kScaleWidth(14);
    [self.view addSubview:rightview];
    
    UIButton *rigBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(14) title:@"  兑换"];
    [rigBtn setImage:[kIMAGEMake(kHMD("task_jf")) imageByResizeToSize:CGSizeMake(kScaleWidth(20), kScaleWidth(20))] forState:UIControlStateNormal];

    [self.view addSubview:rigBtn];
    [rigBtn addTarget:self action:@selector(touchExchge) forControlEvents:UIControlEventTouchUpInside];
    
    rigBtn.whc_Size(kScaleWidth(74), kScaleWidth(28)).whc_RightSpace(0).whc_TopSpaceEqualViewOffset(img2, 8);
    rightview.whc_Height(kScaleWidth(28)).whc_CenterYToView(0, rigBtn).whc_LeftSpaceEqualView(rigBtn).whc_RightSpaceEqualViewOffset(rigBtn, -30);

    
    
    UIView *headView = [UIView new];
    headView.backgroundColor = kWhiteColor;
    [self.view addSubview:headView];
    headView.whc_TopSpaceToView(kScaleWidth(24), img2).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(24));



    UIView *centView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(155))];
    centView.layer.cornerRadius = kScaleWidth(12);

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(50), kScaleWidth(96));
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = kColor(0xffffff);
    collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(12), 0, 0);
    collectionView.delegate = self;
    collectionView.dataSource = self;
    [collectionView registerClass:[QYCLA_SignInBaseCell class] forCellWithReuseIdentifier:kHMD("cell22")];

    [centView addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    UILabel *lab5 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    lab5.text = @"每日签到";
    [centView addSubview:lab5];
    lab5.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    
    collectionView.whc_TopSpaceToView(kScaleWidth(12), lab5).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(100));
    

    UITableView *tableView = [UITableView new];
    tableView.rowHeight = kScaleWidth(76 + 8);
    tableView.showsVerticalScrollIndicator = false;
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    tableView.tableHeaderView = centView;
    tableView.tableFooterView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 30)];
    self.tableView = tableView;
    tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(kScaleWidth(24 + 12), img2);
    
    MJWeakSelf
    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [headView updateCornerRadius:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(kScaleWidth(12), kScaleWidth(12), 0, 0);
        }];
    });
}



- (void)touchExchge {

    if (self.qyParm_taskModel.exchange_star.count == 0) {
        return;;
    }
    
    UIView *view1 = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(400))];
    
    
    CGFloat top = kScaleWidth(54);
    
    self.buttonArr = @[].mutableCopy;
    
    NSArray *arrtit = @[@"星星兑换",@"月亮兑换",@"太阳兑换",@"皇冠兑换"];
    for (int i =0; i<self.qyParm_taskModel.exchange_star.count; i++) {
        if (i >3 ) {
            break;
        }
        
        NSDictionary *dic = self.qyParm_taskModel.exchange_star[i];
        
        UIView *body = [UIView new];
        body.backgroundColor = kBackgroundColor;
        body.layer.cornerRadius = kScaleWidth(6);
        [view1 addSubview:body];
        body.whc_Size(kScaleWidth(343), kScaleWidth(73)).whc_CenterX(0).whc_TopSpace(top);
        
        UIImageView *img1 = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("task_star"), @(i+1).stringValue)];

        [body addSubview:img1];
        img1.whc_SizeWH(kScaleWidth(36)).whc_CenterY(0).whc_LeftSpace(kMargin16);
        
        UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
        lab1.text = arrtit[i];
        [body addSubview:lab1];
        
        UILabel *lab12 = [UILabel newLabByColor:kThemeOldColor font:kGlobelMediumFont(12)];
        lab12.text = [NSString stringWithFormat:@"消耗%@积分",[dic objectForKey:@"score"]];
        [body addSubview:lab12];

        lab1.whc_LeftSpaceToView(kScaleWidth(20), img1).whc_TopSpace(kMargin16);
        lab12.whc_BottomSpace(kMargin16).whc_LeftSpaceEqualView(lab1);
        
        UIButton *rigbtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"兑换"];
        [body addSubview:rigbtn];
        rigbtn.whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_RightSpace(kMargin15).whc_CenterY(0);
        rigbtn.layer.cornerRadius = kScaleWidth(14);
        rigbtn.tag = i+1;
        [self.buttonArr addObject:rigbtn];
        [rigbtn addTarget:self action:@selector(touchExchgeClick:) forControlEvents:UIControlEventTouchUpInside];
        
        top += kScaleWidth(73+8);
    }
    
    [self reloadBtn];

    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab1.text = @"积分兑换";
    [view1 addSubview:lab1];
    lab1.whc_CenterX(0).whc_TopSpace(kMargin16);
    
    UIButton *righBnt = [UIButton new];
    [righBnt setImage:kIMAGEMake(kHMD("home_right_wenhao_black")) forState:UIControlStateNormal];
    [view1 addSubview:righBnt];
    righBnt.whc_SizeWH(kScaleWidth(24)).whc_TopSpace(kMargin16).whc_RightSpace(kMargin16);
    
    MJWeakSelf
    [righBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        NSMutableAttributedString *str = [QYCLA_YZEGlobalTool qyFunc_markString:weakSelf.qyParm_taskModel.exchange_rule color:kTitleColor666 font:kGlobelRegularFont(14)];
        LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
            label.text = @"兑换说明";
            label.font = kGlobelMediumFont(16);
            label.textColor = kTitleColor222;
        })
        .LeeAddContent(^(UILabel * _Nonnull label) {
            label.attributedText = str;
            label.textAlignment = NSTextAlignmentLeft;
        })
        .LeeClickBackgroundClose(true)
        .LeeQueue(true)
        .LeePriority(110)
        .LeeShow();
    }];
    
    
    [QYCLA_YZEGlobalTool qyFunc_showSheetCustomView:view1];
}

- (void)touchExchgeClick:(UIButton *)sender {
    NSDictionary *dic = self.qyParm_taskModel.exchange_star[sender.tag-1];
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_scroreExcStarWithParameters:@{kHMD("star_num"):[dic objectForKey:kHMD("star")]} qySucHandler:^(id  _Nonnull responseObject) {

        [Toast showTipsViewWithString:@"兑换成功"];
        [weakSelf reloadBtn];
        NSNumber * csor = [dic objectForKey:kHMD("score")];


        weakSelf.qyParm_taskModel.user_score = @(weakSelf.qyParm_taskModel.user_score.integerValue - csor.integerValue).stringValue;
        weakSelf.scoreLab.text = weakSelf.qyParm_taskModel.user_score;
    }];
}

- (void)reloadBtn {
    if (self.buttonArr) {
        if (self.buttonArr.count > 0) {
            for (int i = 0; i<self.buttonArr.count; i++) {
                UIButton *but1 = self.buttonArr[i];
                NSDictionary *dic = self.qyParm_taskModel.exchange_star[i];
                NSNumber * csor = [dic objectForKey:kHMD("score")];

                if (self.qyParm_taskModel.user_score.integerValue < csor.integerValue) {
                    but1.backgroundColor = [kThemeOldColor colorWithAlphaComponent:0.5];
                }else{
                    but1.backgroundColor = kThemeOldColor;
                }
            }
        }
    }
}




- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/index") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];


        QYCLA_TaskCenterModel *qyParm_taskModel = [QYCLA_TaskCenterModel qyFunc_modelWithJson:d];
        self.qyParm_taskModel = qyParm_taskModel;
        
        [self.dataSourceArray0 removeAllObjects];
        [self.dataSourceArray0 addObjectsFromArray:qyParm_taskModel.signin_config];
        [self.collectionView reloadData];

        
        [self.dataSourceArray removeAllObjects];
        [self.dataSourceArray2 removeAllObjects];
        
        for (YZETaskCenterListModel *qyParm_listModel in qyParm_taskModel.once_task_list) {
            if (![qyParm_listModel.reward_flg isEqualToString:@"Y"]) {

                [self.dataSourceArray addObject:qyParm_listModel];
            }
        }

        [self.dataSourceArray2 addObjectsFromArray:qyParm_taskModel.daily_task_list];
        [self.tableView reloadData];
        self.scoreLab.text = self.qyParm_taskModel.user_score;
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:NO];
    
}

- (void)yze_sign {
    MJWeakSelf
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/signinAdd") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];

        QYCLA_SignedInModel *qyParm_signedInModel = [QYCLA_SignedInModel qyFunc_modelWithJson:d];
        weakSelf.qyParm_signedInModel = qyParm_signedInModel;

        QYCLA_UserModel *qyParm_userModel = [QYCLA_UserDefaults qyFunc_getUserModel];
        qyParm_userModel.user_score = qyParm_signedInModel.user_score;
        [QYCLA_UserDefaults qyFunc_storeUserModel:qyParm_userModel];
         
        weakSelf.scoreLab.text = qyParm_signedInModel.user_score;
        
        if ([qyParm_signedInModel.special_goods_flg isEqualToString:@"Y"]) {

            [KKPSVG parseUrl:qyParm_MCOSVGA9 completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                if (videoItem != nil) {
                    weakSelf.player.hidden = NO;
                    weakSelf.player.videoItem = videoItem;
                    [weakSelf.player startAnimation];
                }
            }];
        } else {
            [weakSelf yze_completeSignin];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)yze_completeSignin {
    NSInteger signinTotal = [self.qyParm_taskModel.user_signin_serial_total integerValue];
    signinTotal++;
    self.qyParm_taskModel.user_signin_serial_total = @(signinTotal).stringValue;
    self.qyParm_taskModel.today_is_signin = @"Y";

    [self.collectionView reloadData];
    [Toast showTipsViewWithString:@"签到成功"];
}


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    [player stopAnimation];
    self.player.hidden = YES;
    [self yze_completeSignin];
    [QYCLA_SignInGainView qyFunc_gainViewWithSignedInModel:self.qyParm_signedInModel];
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray0.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SignInBaseCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell22") forIndexPath:indexPath];

    
    YZESigninConfigBaseModel *model = self.dataSourceArray0[indexPath.row];

    [cell qyFunc_setCellDataWithModel:model :self.qyParm_taskModel];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    if (![self.qyParm_taskModel.today_is_signin isEqualToString:@"Y"]) {
        [self yze_sign];
    }
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (scrollView == self.tableView) {
        CGFloat sectionHeaderHeight = kScaleWidth(48 - 12);
        if (scrollView.contentOffset.y<=sectionHeaderHeight&&scrollView.contentOffset.y>=0) {
            scrollView.contentInset = UIEdgeInsetsMake(-scrollView.contentOffset.y, 0, 0, 0);
        } else if (scrollView.contentOffset.y>=sectionHeaderHeight) {
            scrollView.contentInset = UIEdgeInsetsMake(-sectionHeaderHeight, 0, 0, 0);
        }
    }
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return kScaleWidth(48 - 12);
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UIView *view1  = [UIView new];
    view1.backgroundColor = kWhiteColor;
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    [view1 addSubview:lab2];
    if (section == 0 && self.dataSourceArray.count > 0) {
        lab2.text = @"新手任务";
    }else{
        lab2.text = @"每日任务";
    }
    lab2.whc_BottomSpace(kScaleWidth(8)).whc_LeftSpace(kMargin16);
    return view1;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    if (self.dataSourceArray.count > 0) {
        return 2;
    }
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0 && self.dataSourceArray.count > 0) {
        return self.dataSourceArray.count;
    }
    return self.dataSourceArray2.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_TaskListBaseCell *cell = [QYCLA_TaskListBaseCell qyFunc_cellWithTableView:tableView];
    cell.delegate = self;
    cell.indexPath = indexPath;
    
    if (indexPath.section == 0 && self.dataSourceArray.count > 0) {
        YZETaskCenterListModel *qyParm_listModel = self.dataSourceArray[indexPath.row];
        [cell qyFunc_setCellDatawithData:qyParm_listModel];
    }else{
        YZETaskCenterListModel *qyParm_listModel = self.dataSourceArray2[indexPath.row];
        [cell qyFunc_setCellDatawithData:qyParm_listModel];
    }
    
    return cell;
}

- (void)qyFunc_listCell:(QYCLA_TaskListBaseCell *)cell didClickButtonWithIndexPath:(NSIndexPath *)indexPath {
    MJWeakSelf
    YZETaskCenterListModel *qyParm_listModel;
    if (indexPath.section == 0 && self.dataSourceArray.count > 0) {
        qyParm_listModel = self.dataSourceArray[indexPath.row];
    }else{
        qyParm_listModel = self.dataSourceArray2[indexPath.row];
    }
    
    if ([qyParm_listModel.reward_flg isEqualToString:@"N"]) {

        if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_set_voice")]) {
            QYCLA_NewAddVoiceController *qyParm_voice = [[QYCLA_NewAddVoiceController alloc] init];
            [self.navigationController pushViewController:qyParm_voice animated:YES];
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_set_image")]) {
            QYCLA_EditAlbumController *album = [[QYCLA_EditAlbumController alloc] init];
            [self.navigationController pushViewController:album animated:YES];
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_bind_phone")]) {
            QYCLA_BindPhoneController *vc = [[QYCLA_BindPhoneController alloc] init];
            vc.isQuick = true;
            [self presentPanModal:vc];
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_collect_room")]) {
            [self qyFunc_jumpToParty];
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_certification")]) {

            QYCLA_UserCertificationController *certifi = [[QYCLA_UserCertificationController alloc] init];
            [self.navigationController pushViewController:certifi animated:YES];
            
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_has_pass_posts")]) {

            QYCLA_XZZoneBaseVC *zone = [[QYCLA_XZZoneBaseVC alloc] init];
            zone.view.backgroundColor = [UIColor whiteColor];
            [self.navigationController pushViewController:zone animated:YES];
            
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_once_finish_once_task")]) {

        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_room_buy_gift")] || [qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_room_send_chat")] || [qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_online_minute")] || [qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_get_score_gift")]) {
            
            [self qyFunc_jumpToParty];
        }  else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_recharge_times")]) {

            QYCLA_MyCoinController *coin = [[QYCLA_MyCoinController alloc] init];
            [self.navigationController pushViewController:coin animated:YES];
            
            coin.qyParm_rechargeSuccessHandler = ^{
                if ([qyParm_listModel.reward_flg isEqualToString:@"N"]) {

//                    qyParm_listModel.reward_flg = @"C";
//
//                    [cell qyFunc_setCellDatawithData:qyParm_listModel];
//                    weakSelf.qyParm_taskModel.once_task_finished_count ++;
                }
            };
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_chat_user_number")]) {

           self.tabBarController.selectedIndex = 2;
           [self.navigationController popToRootViewControllerAnimated:NO];
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_share_times")]) {

                   
            self.qyParm_shareView.qyParm_baseModel = self.qyParm_taskModel.share;
            [self.qyParm_shareView qyFunc_showView];
            self.qyParm_shareView.qyParm_shareSuccessHandler = ^(NSString * _Nonnull type) {
                
                NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
                parameters[@"category"] = kHMD("download");

                parameters[kHMD("method")] = type;

                [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/shareSuccess") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

                    if ([qyParm_listModel.reward_flg isEqualToString:@"N"]) {

                        NSInteger finish =  weakSelf.qyParm_taskModel.once_task_finished_count;
                       weakSelf.qyParm_taskModel.once_task_finished_count = (finish++);
                       qyParm_listModel.reward_flg = @"C";

                       [cell qyFunc_setCellDatawithData:qyParm_listModel];
                    }
                } qyFiaHandler:^(NSError * _Nonnull error) {
                }];
            };
        } else if ([qyParm_listModel.task_flg isEqualToString:kHMD("task_daily_finish_daily_task")]) {
        }
    } else if ([qyParm_listModel.reward_flg isEqualToString:@"C"]) {


        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("task_id")] = qyParm_listModel.task_id;

        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/task/getReward") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            NSDictionary *d = [responseObject valueForKey:@"d"];

            NSString *score = [NSString stringWithFormat:@"%@", [d valueForKey:@"score"]];
            NSString *user_score = [NSString stringWithFormat:@"%@", [d valueForKey:@"user_score"]];
            weakSelf.qyParm_taskModel.user_score = user_score;
            qyParm_listModel.reward_flg = @"Y";

            if (score.isNotBlank && ![score isEqualToString:@"0"]) {

                [Toast showTipsViewWithString:[NSString stringWithFormat:@"积分+%@", score]];
            }
            [cell qyFunc_setCellDatawithData:qyParm_listModel];
            weakSelf.scoreLab.text = weakSelf.qyParm_taskModel.user_score;
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
        
    }

    
}



- (void)qyFunc_jumpToParty {
    self.tabBarController.selectedIndex = 1;
    [self.navigationController popToRootViewControllerAnimated:NO];
}






- (void)qyFunc_integralDetail {
    QYCLA_IntegralDetailConttroller *qyParm_detail = [[QYCLA_IntegralDetailConttroller alloc] init];
    [self.navigationController pushViewController:qyParm_detail animated:true];
}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    UIBarButtonItem *backItem2 = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_integralDetail) titleColor:kRGBColor(0xffffff, 0.8) titleFont:kGlobelRegularFont(12) title:@"积分明细"];
    self.gk_navRightBarButtonItem = backItem2;

}

- (QYCLA_ShareView *)qyParm_shareView {
    if (!_qyParm_shareView) {
        QYCLA_ShareView *qyParm_shareView = [[QYCLA_ShareView alloc] init];
        qyParm_shareView.frame = self.view.bounds;
        [self.view addSubview:qyParm_shareView];
        _qyParm_shareView = qyParm_shareView;
    }
    return _qyParm_shareView;
}




- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
    }
}


- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine_task_center");
}




- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
}



- (SVGAPlayer *)player{
    if (!_player) {
        
        CGFloat playerW = kScaleWidth(128);
        CGFloat playerH = kScaleWidth(128);
        CGFloat playerX = (kWidth - playerW) * 0.5;
        CGFloat playerY = (kHeight - playerH) * 0.5;
        CGRect playerF = CGRectMake(playerX, playerY, playerW, playerH);
        
        _player = [[SVGAPlayer alloc]initWithFrame:playerF];
        _player.delegate = self;
        _player.hidden = YES;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self.view addSubview:_player];
    }
    return _player;
}


@end
