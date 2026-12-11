#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_HomePageBaseHeaderView.h"
#import "WHomePageHeaderNewView.h"
#import "JXPagerView.h"
#import "JXCategoryView.h"
#import "QYCLA_HomePageBaseFooterView.h"
#import "QYCLA_CZHPopView.h"

#import "QYCLA_ReportBaseController.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_HomePageZoneVC.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_ShareView.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import <SVGA.h>
#import "QYCLA_MineEditDataController.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_NewOrderVC.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_FansVM.h"
#import "QYCLA_HomePageSkillVC.h"
#import "QYCLA_HomePageGiftVC.h"
#import "QYCLA_WHPBtwMgrModel.h"
#import "TFBtwRelationModel.h"
#import "HomePageRelationVC.h"


@interface QYCLA_HomePageBaseController ()<JXPagerViewDelegate, JXCategoryViewDelegate, YZEHomePageBaseFooterViewDelegate>
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *giftView2;

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;
@property (nonatomic, strong) WHomePageHeaderNewView *qyParm_headerView;
@property (nonatomic, weak) QYCLA_HomePageBaseFooterView *qyParm_footerView;

@property (nonatomic, strong) JXPagerView *qyParm_pagingView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSMutableArray <NSString *> *titles;

@property (nonatomic, strong) QYCLA_HomePageZoneVC *qyParm_dynamic;




@property (nonatomic, strong) QYCLA_HomePageBaseModel *qyParm_baseModel;
@property (nonatomic, weak) QYCLA_ShareView *qyParm_shareView;
@property (nonatomic, weak) UIButton *qyParm_backButton;
@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, weak) UIButton *qyParm_editButton;
@property (nonatomic, weak) UIButton *qyParm_onlineButton;


@property (nonatomic, strong) UIScrollView *scrollView;

@property (nonatomic, assign) CGFloat qyParm_originHeaderHeight;
@end

@implementation QYCLA_HomePageBaseController
-(void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self name:@"kNotificationDeleteRealtionPreson" object:nil];
}

- (NSString *)voicepp_pointUpLoadPage_id{
    return kHMD("personal_home_page");
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    [self eiliao_setUpNavigationBar];
    [self qyFunc_setupUI];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(getIntData) name:@"kNotificationDeleteRealtionPreson" object:nil];
    
    [self qyFunc_getData];

}

- (void)eiliao_setUpNavigationBar {
    
    self.gk_navTitle = @"";
    self.gk_navTitleColor = YZENavigationBarTranslucentTitleColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_back) resourceImage:@"navigationbar_back_white"];;
    UIBarButtonItem *backItem2 = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_back2) titleColor:kGreenColor titleFont:kGlobelRegularFont(12) title:@"在线"];
    
    self.gk_navLeftBarButtonItems = @[backItem,backItem2];
    self.qyParm_backButton = backItem.customView;
    self.qyParm_onlineButton = backItem2.customView;

    UIBarButtonItem *more = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_more) resourceImage:kHMD("homepage_more")];
    self.qyParm_moreButton = more.customView;
    UIBarButtonItem *edit = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_edit) resourceImage:kHMD("user_edit_w_b")];
    self.qyParm_editButton = edit.customView;
    self.gk_navRightBarButtonItems = @[more,edit];
    
}

- (void)qyFunc_setupUI {
    
    WHomePageHeaderNewView *qyParm_headView = [[WHomePageHeaderNewView alloc]init];
    qyParm_headView.size = CGSizeMake(kWidth, kScaleWidth(360)+kNavigationBarHeight);
    self.qyParm_headerView = qyParm_headView;
    
    self.qyParm_pagingView = [[JXPagerView alloc] initWithDelegate:self];
    self.qyParm_pagingView.backgroundColor = kBackgroundColor;
    [self.view addSubview:self.qyParm_pagingView];
    self.qyParm_pagingView.listContainerView.collectionView.backgroundColor = UIColor.clearColor;
    self.qyParm_pagingView.mainTableView.gestureDelegate = self;
    self.qyParm_pagingView.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    self.qyParm_pagingView.pinSectionHeaderVerticalOffset = kNavigationBarHeight;
    [self.qyParm_pagingView.mainTableView bringSubviewToFront:self.qyParm_pagingView.mainTableView.mj_header];

    kWeakObj(self)
    self.qyParm_pagingView.mainTableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self)
        if (self.qyParm_categoryView.selectedIndex == 0) {
            QYCLA_HomePageZoneVC *list = (QYCLA_HomePageZoneVC *)self.qyParm_pagingView.validListDict[@(0)];
            
            kWeakObj(self)
            [list qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
                kStrongObj(self)
                [self.qyParm_pagingView.mainTableView endHeaderRefresh];
            }];
        }else if (self.qyParm_categoryView.selectedIndex == 1){
            HomePageRelationVC *list = (HomePageRelationVC *)self.qyParm_pagingView.validListDict[@(1)];
            kWeakObj(self)
            [list qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
                kStrongObj(self)
                [self.qyParm_pagingView.mainTableView endHeaderRefresh];
            }];
        }else{
            QYCLA_HomePageGiftVC *list = (QYCLA_HomePageGiftVC *)self.qyParm_pagingView.validListDict[@(2)];
            kWeakObj(self)
            [list qyFunc_addHeaderRefreshWithRefreshEndHandler:^{
                kStrongObj(self)
                [self.qyParm_pagingView.mainTableView endHeaderRefresh];
            }];
        }
    }];
    
    
    MJWeakSelf
    [self.qyParm_headerView setQyParm_changeHeight:^(CGFloat height) {
        weakSelf.qyParm_headerView.frame = CGRectMake(0, 0, kWidth, height);
        if (weakSelf.qyParm_originHeaderHeight == height) {
            return ;
        } else {
            weakSelf.qyParm_originHeaderHeight = height;
            [weakSelf.qyParm_pagingView refreshTableHeaderView];
            [weakSelf.qyParm_pagingView.mainTableView bringSubviewToFront:weakSelf.qyParm_pagingView.mainTableView.mj_header];
        }
    }];
    [self.qyParm_headerView setQyParm_baseModel:self.qyParm_baseModel];
    self.qyParm_headerView.frame = CGRectMake(0, 0, self.view.width, self.qyParm_headerView.height);
    
}


- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.qyParm_headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_headerView.height;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return kScaleWidth(44);
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.qyParm_categoryView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    
    return self.titles.count;
}


- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index{
    
    if (index == 0) {
        self.qyParm_dynamic = [[QYCLA_HomePageZoneVC alloc] init];
        self.qyParm_dynamic.position = self.user_id;

        MJWeakSelf
        [self.qyParm_dynamic setQyParm_giftBlock:^(HNZoneModel * _Nonnull model) {
            weakSelf.giftView2.qyParm_posts_id = model.short_posts_id;
            weakSelf.giftView2.user_id = model.user_id;
            [weakSelf.giftView2 qyFunc_recieveUserWithUser_avatar:model.user_avatar user_nickname:model.user_nickname];
            [weakSelf.giftView2 qyFunc_showView];
        }];
        return self.qyParm_dynamic;

    }else if (index == 1){
        HomePageRelationVC *myRoomVC = [[HomePageRelationVC alloc] init];
        myRoomVC.user_id = self.user_id;
        myRoomVC.qyParm_baseModel = self.qyParm_baseModel;
        return myRoomVC;
    }else{
        QYCLA_HomePageGiftVC *giftVc = [[QYCLA_HomePageGiftVC alloc] init];
        giftVc.user_id = self.user_id;
        return giftVc;
    }
    
    return nil;
}



- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getUserInfoWithUser_id:self.user_id qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];


        QYCLA_HomePageBaseModel *qyParm_baseModel = [QYCLA_HomePageBaseModel qyFunc_modelWithJson:data];
        weakSelf.qyParm_baseModel = qyParm_baseModel;
        [weakSelf qyFunc_setViewData];
        
        if (qyParm_baseModel.say_hi_stay_duration.integerValue > 0) {
            [weakSelf performSelector:@selector(sendHi) withObject:nil afterDelay:qyParm_baseModel.say_hi_stay_duration.integerValue];
        }
        
        weakSelf.qyParm_dynamic.qyParm_baseModel = self.qyParm_baseModel;

        
    } qyParm_endRefresh:^{
        [weakSelf.qyParm_pagingView.mainTableView.mj_header endRefreshing];
    } showLoading:NO];
    
    
    [QYCLA_FansVM getFansInfoSuc:@{kHMD("to_user_id"):self.user_id} qySucHandler:^(id  _Nonnull result) {
        QYCLA_FansteamModel *model = [QYCLA_FansteamModel yy_modelWithDictionary:result[@"d"]];

        if (model.group_info.group_name.isNotBlank) {
            if (model.group_info.group_name.length > 0) {
                [weakSelf.qyParm_headerView fanstSetArray:model.list withCount:model.group_info.fans_total_number];
            }
        }
    } qyParm_endRefresh:^{
    } tableView:nil];
    
}
- (void)qyFunc_setViewData {
    
    self.qyParm_onlineButton.hidden = ![self.qyParm_baseModel.user_online_flg isEqualToString:@"Y"];

    [self mainTableViewDidScroll:self.qyParm_pagingView.mainTableView];

    if ([self.qyParm_baseModel.user_written_off_flg isEqualToString:@"Y"] || [self.qyParm_baseModel.user_login_forbid_flg isEqualToString:@"Y"]) {

        self.qyParm_footerView.hidden = YES;
        self.qyParm_categoryView.hidden = YES;
        self.qyParm_pagingView.mainTableView.scrollEnabled = false;
    } else {
        if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            self.qyParm_footerView.hidden = YES;
        } else {
            self.qyParm_footerView.hidden = NO;
        }
        self.qyParm_categoryView.hidden = NO;
        [self.qyParm_footerView qyFunc_setViewDataModel:self.qyParm_baseModel];
    }
    
    [self.qyParm_headerView setQyParm_baseModel:self.qyParm_baseModel];
    
    if (self.qyParm_baseModel.user_profile_effects_source.isNotBlank) {
        MJWeakSelf
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:self.qyParm_baseModel.user_profile_effects_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            if (videoItem != nil) {
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        } failureBlock:^(NSError * _Nullable error) {
            
        }];
    }
    
}




- (NSMutableArray<NSString *> *)titles {
    
    if (!_titles) {
        _titles = [NSMutableArray arrayWithArray:@[@"资料",@"关系",@"礼物墙"]];
    }
    return _titles;
}

- (void)qyFunc_edit {
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        QYCLA_MineEditDataController *edit = [[QYCLA_MineEditDataController alloc] init];
        [self.navigationController pushViewController:edit animated:true];
    }else{
        [self sweet_didTouchToFollowOrUnfollowUserWithFooterView2:self.qyParm_footerView];
    }
}
- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:YES];
}
- (void)qyFunc_back2 {
    
}

- (void)qyFunc_more {
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]){
        [self fenxiang];
        return;
    }
    QYCLA_CZHPopView *popView = [QYCLA_CZHPopView czh_popUpWithPoint:CGPointMake( kScaleWidth(287.5), kNavigationBarHeight)];
    MJWeakSelf
    if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        if ([self.qyParm_baseModel.user_black_flg isEqualToString:@"Y"]) {

            [popView czh_addItemWithImageName:@"" title:@"取消拉黑" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
                [QYCLA_CommonRequestManager qyFunc_userCancelBlackWithUser_id:self.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
                    weakSelf.qyParm_baseModel.user_black_flg = @"N";

                    if (weakSelf.qyParm_blackHandler) {
                        weakSelf.qyParm_blackHandler(@"N");

                    }
                }];
                
            }];
        } else {
            [popView czh_addItemWithImageName:@"" title:@"拉黑" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
                [QYCLA_YZEGlobalTool qyFunc_showTitle:@"确认拉黑对方？" content:@"拉黑后将不会收到对方消息,\n请在“我的-设置-黑名单”中解除" leftTitle:@"取消"  rightRititle:@"确认" rightAction:^{
                    [QYCLA_CommonRequestManager qyFunc_userSetBlackWithUser_id:weakSelf.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
                        weakSelf.qyParm_baseModel.user_black_flg = @"Y";

                        if (weakSelf.qyParm_blackHandler) {
                            weakSelf.qyParm_blackHandler(@"Y");

                        }
                    }];

                }];
            }];
        }
        [popView czh_addItemWithImageName:@"" title:@"举报" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
            
            QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
            report.user_id = weakSelf.qyParm_baseModel.user_id;
            report.nickname = weakSelf.qyParm_baseModel.user_nickname;
            [weakSelf.navigationController pushViewController:report animated:YES];
        }];
    }
    
    
    
//    [popView czh_addItemWithImageName:@"" title:@"分享" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
//        [weakSelf fenxiang];
//    }];
    
    if (![self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] && [QYCLA_UserDefaults qyFunc_getUserModel].roleType == YZEUserRoleSuperAdmin) {
        [popView czh_addItemWithImageName:@"" title:@"封号" qyParm_clickHandler:^(CZHPopItem * _Nonnull item) {
            [weakSelf fenghao];
        }];
    }
    [popView qyFunc_showView];
}


- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, kScaleWidth(44))];
        _qyParm_categoryView.contentEdgeInsetLeft = kMargin16;
        _qyParm_categoryView.cellWidthIncrement = 10;
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = [UIColor clearColor];
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kTitleColor222;
        _qyParm_categoryView.titleSelectedFont = kGlobelSemiboldFont(18);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(14);
        _qyParm_categoryView.titleColor = [UIColor ls_colorWithHexString:@"#181818" alpha:0.5];
        _qyParm_categoryView.contentScrollView = self.qyParm_pagingView.listContainerView.collectionView;
        _qyParm_categoryView.averageCellSpacingEnabled = false;
        
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = kIMAGEMake(kHMD("home_blue_line"));
        indicatorImageView.indicatorImageViewSize = CGSizeMake(kScaleWidth(15), kScaleWidth(5));
        indicatorImageView.verticalMargin = kScaleWidth(2);
        _qyParm_categoryView.indicators = @[indicatorImageView];

    }
    return _qyParm_categoryView;
}


- (void)qyFunc_didTouchToFollowOrUnfollowUserWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView {
    MJWeakSelf
    [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:self.user_id WithSuccessHandler:^{
        QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
        
       __block YZESkillSharingCategoryUserModel *model = [YZESkillSharingCategoryUserModel yy_modelWithJSON:[weakSelf.qyParm_baseModel.technician_list.firstObject yy_modelToJSONString]];
        if (weakSelf.tentId.isNotBlank) {
            [weakSelf.qyParm_baseModel.technician_list enumerateObjectsUsingBlock:^(YZEHomePageBaseSkillListModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                if ([obj.technician_id isEqualToString:weakSelf.tentId]) {
                    model = [YZESkillSharingCategoryUserModel yy_modelWithJSON:[obj yy_modelToJSONString]];
                }
            }];
        }
        orderVC.qyParm_skillModel = model;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:orderVC];
    }];
}



- (void)sweet_didTouchToFollowOrUnfollowUserWithFooterView2:(QYCLA_HomePageBaseFooterView *)qyParm_footerView {
    
    MJWeakSelf
    if ([self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]) {

        [QYCLA_CommonRequestManager qyFunc_unfollowUserWithUser_id:self.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
            weakSelf.qyParm_baseModel.user_follow_flg = @"N";

            if (weakSelf.qyParm_followHandler) {
                weakSelf.qyParm_followHandler(@"N");

            }
            NSInteger fansTotal = [weakSelf.qyParm_baseModel.user_fans_total integerValue];
            fansTotal--;
            if (fansTotal <= 0) {
                fansTotal = 0;
            }
            weakSelf.qyParm_baseModel.user_fans_total = @(fansTotal).stringValue;
            [weakSelf qyFunc_setViewData];
        }];
    } else {
        [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:self.qyParm_baseModel.user_id qySucHandler:^(id  _Nonnull responseObject) {
            weakSelf.qyParm_baseModel.user_follow_flg = @"Y";

            if (weakSelf.qyParm_followHandler) {
                weakSelf.qyParm_followHandler(@"Y");

            }
            
            NSInteger fansTotal = [weakSelf.qyParm_baseModel.user_fans_total integerValue];
            fansTotal++;
            weakSelf.qyParm_baseModel.user_fans_total = @(fansTotal).stringValue;
            [weakSelf qyFunc_setViewData];
        }];
    }

}

- (void)qyFunc_didTouchToSendGiftWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView {
    [self.qyParm_giftView qyFunc_showView];
}


- (void)qyFunc_didTouchToPrivateChatWithFooterView:(QYCLA_HomePageBaseFooterView *)qyParm_footerView {
    
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in self.navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:self.user_id]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    
    if (qyParm_chat) {
        [self.navigationController popToViewController:qyParm_chat animated:YES];
    } else {
        qyParm_chat = [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.user_id];

        
    }
    
    MJWeakSelf
    qyParm_chat.qyParm_followHandler = ^(NSString * _Nonnull qyParm_isFollow) {
        weakSelf.qyParm_baseModel.user_follow_flg = qyParm_isFollow;
        [weakSelf qyFunc_setViewData];
    };
}


- (void)fenghao {
    QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
    report.qyParm_isFenghao = true;
    report.user_id = self.qyParm_baseModel.user_id;
    report.nickname = self.qyParm_baseModel.user_nickname;
    [self.navigationController pushViewController:report animated:YES];
}

- (void)fenxiang {
    self.qyParm_shareView.qyParm_baseModel = self.qyParm_baseModel.share;
    [self.qyParm_shareView qyFunc_showView];
    
    MJWeakSelf
    self.qyParm_shareView.qyParm_shareSuccessHandler = ^(NSString * _Nonnull type) {
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"category"] = kHMD("profile");

        parameters[kHMD("method")] = type;

        parameters[kHMD("to_user_id")] = weakSelf.user_id;
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/profile/shareSuccess") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        } qyFiaHandler:^(NSError * _Nonnull error) {
        }];
    };

}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
//    [self mainTableViewDidScroll:self.qyParm_pagingView.mainTableView];
    
    [self performSelector:@selector(qyFunc_requestStay_chat) withObject:nil afterDelay:5];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.qyParm_headerView qyFunc_pauseVoice];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
}




- (void)mainTableViewDidScroll:(UIScrollView *)scrollView {
    BOOL qyParm_isMy = [self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id];
    
    CGFloat offsetY = scrollView.contentOffset.y;
    CGFloat hei1 =  kScaleWidth(150);
    NSString *followStr = [self.qyParm_baseModel.user_follow_flg isEqualToString:@"Y"]?kHMD("homepage_follow_add_true"):kHMD("homepage_follow_add");
    if (offsetY > hei1) {
        CGFloat hei = kScaleWidth(375)-hei1;
        CGFloat alpha = 1 - ((hei - offsetY) / hei);
        self.gk_navBarAlpha = alpha;
        self.gk_navTitleColor = kTitleColor222;
        self.gk_navTitle = self.qyParm_baseModel.user_nickname;
        self.gk_navBackgroundColor = [UIColor whiteColor];
        
        self.gk_statusBarStyle = UIStatusBarStyleDefault;

        [self.qyParm_backButton setImage:[UIImage backNavBlack] forState:UIControlStateNormal];
        [self.qyParm_moreButton setImage:qyParm_isMy?kIMAGEMake(kHMD("user_home_fenxiang_black")):kIMAGEMake(kHMD("homepage_more_black")) forState:UIControlStateNormal];
        [self.qyParm_editButton setImage:qyParm_isMy?kIMAGEMake(kHMD("user_edit_w_b")):kIMAGEMake(kstrForMat(followStr, kHMD("_black"))) forState:UIControlStateNormal];
    } else {
        self.gk_navBarAlpha = 0;
        self.gk_navTitle = @"";
        self.gk_navBackgroundColor = [UIColor clearColor];
        self.gk_statusBarStyle = UIStatusBarStyleLightContent;

        [self.qyParm_backButton setImage:[QYCLA_Image qyFunc_imageNamed:@"navigationbar_back_white"] forState:UIControlStateNormal];
        [self.qyParm_moreButton setImage:qyParm_isMy?kIMAGEMake(kHMD("user_home_fenxiang")):kIMAGEMake(kHMD("homepage_more_white")) forState:UIControlStateNormal];
        [self.qyParm_editButton setImage:qyParm_isMy?kIMAGEMake(kHMD("user_edit_w")):kIMAGEMake(kstrForMat(followStr, kHMD("_white"))) forState:UIControlStateNormal];

    }

    if (offsetY == self.qyParm_headerView.height -kNavigationBarHeight) {
        self.qyParm_categoryView.backgroundColor = kWhiteColor;
    }else{
        self.qyParm_categoryView.backgroundColor = UIColor.clearColor;
    }
    [self.qyParm_headerView updateHeaderImageViewFrameWithOffsetY:offsetY];
}



- (void)qyFunc_requestStay_chat {
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return;
    }
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;;

    parameters[@"category"] = kHMD("stay_chat");



    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/message/notificationSend") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}





- (void)sendHi {
    [QYCLA_CommonRequestManager qyFunc_userSendSayHiWithParameters:@{kHMD("say_hi_type"):kHMD("say_hi_type_profile"),kHMD("to_user_id"):self.user_id} qySucHandler:^{

    }];
}




- (QYCLA_HomePageBaseFooterView *)qyParm_footerView {
    
    if (!_qyParm_footerView) {
        QYCLA_HomePageBaseFooterView *qyParm_footerView = [[QYCLA_HomePageBaseFooterView alloc] init];
        
        if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            qyParm_footerView.hidden = YES;
        } else {
            qyParm_footerView.hidden = NO;
        }
        qyParm_footerView.backgroundColor = [UIColor clearColor];
        qyParm_footerView.delegate = self;
        [self.view addSubview:qyParm_footerView];
        _qyParm_footerView = qyParm_footerView;
    }
    return _qyParm_footerView;
}


- (QYCLA_BaseGiftMaskView *)giftView2 {
    
    if (!_giftView2) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.qyParm_onlyShowPack = YES;
        [self.view addSubview:qyParm_giftView];
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
        };
        _giftView2 = qyParm_giftView;
    }
    return _giftView2;
}

- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.user_id = self.user_id;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.qyParm_baseModel.user_avatar user_nickname:self.qyParm_baseModel.user_nickname];
        [self.view addSubview:qyParm_giftView];
        _qyParm_giftView = qyParm_giftView;
        
        MJWeakSelf
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            NSMutableDictionary *gift = [NSMutableDictionary dictionary];
            gift[kHMD("charmAddNum")] = qyParm_detailModel.charm_exp;
            gift[@"giftId"] = qyParm_detailModel.gift_id;
            gift[kHMD("giftLogo")] = qyParm_detailModel.gift_logo;
            gift[kHMD("giftName")] = qyParm_detailModel.gift_name;

            gift[kHMD("giftNum")] = qyParm_detailModel.gift_number;

            gift[kHMD("richAddNum")] = qyParm_detailModel.rich_exp;

            
            NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
            dataDic[kHMD("gift")] = gift;

            dataDic[@"msgType"] = kHMD("gift");



            dataDic[@"content"] = [NSString stringWithFormat:@"赠送礼物%@", qyParm_detailModel.gift_name];
            [weakSelf qyFunc_sendMessageWithParameters:dataDic];
            
            
        };
    }
    return _qyParm_giftView;
}

- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters {
    
    
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.qyParm_baseModel.user_avatar;


    qyParm_toUser[@"user_id"] = self.qyParm_baseModel.user_id;



    qyParm_toUser[@"user_nickname"] = self.qyParm_baseModel.user_nickname;


    
    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:parameters];
        
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    }];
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


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldRecognizeSimultaneouslyWithGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer
{
    return YES;
}


- (SVGAPlayer *)player {
    if (!_player) {
        CGRect bouns = CGRectMake(0, 0, kWidth, kHeight);
        _player = [[SVGAPlayer alloc]initWithFrame:bouns];
        _player.userInteractionEnabled = false;
        [self.view addSubview:_player];
    }
    return _player;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGFloat footerY = self.view.height;
    if ([self.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.qyParm_footerView.frame = CGRectZero;
    } else {
        CGFloat footerViewH = 60 + MIN(kSafeAreaBottomHeight, 2);
        CGFloat footerViewX = self.view.bounds.origin.x;
        CGFloat footerViewY = self.view.height - footerViewH;
        CGFloat footerViewW = self.view.width;
        self.qyParm_footerView.frame = CGRectMake(footerViewX, footerViewY, footerViewW, footerViewH);
        footerY = footerViewY;
    }
}


@end


