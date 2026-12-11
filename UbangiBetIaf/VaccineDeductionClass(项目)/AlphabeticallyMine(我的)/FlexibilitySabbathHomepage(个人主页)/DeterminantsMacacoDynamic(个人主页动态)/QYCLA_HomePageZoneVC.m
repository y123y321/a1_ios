
#import "QYCLA_HomePageZoneVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HNZoneCell.h"

#import "QYCLA_HNZoneDetailPageController.h"
#import "QYCLA_HomePageBaseController.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_HNPublishZoneController.h"
#import "HomePageHeadView.h"


@interface QYCLA_HomePageZoneVC ()<DZNEmptyDataSetSource>
@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);

@property (nonatomic, weak) QYCLA_BaseGiftMaskView *giftView2;

@property (nonatomic, strong) HomePageHeadView *headView;

@property (nonatomic, strong) QYCLA_HNZoneLayout *qyParm_playingLayout;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);


@property(nonatomic, weak) UIView *footView;
@end

@implementation QYCLA_HomePageZoneVC

- (void)qyFunc_viewWillAppear {
    
}


- (void)qyFunc_viewWillDissappear {
    [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    self.page = 1;
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navigationBar.hidden = YES;
    [self hn_setUpView];
    
    kWeakSelf
    [QYCLA_MGJRouter registerURLPattern:kHMD("voice_stop2") toHandler:^(NSDictionary *routerParameters) {
        [weakSelf qyFunc_pauseWithLayout2:weakSelf.qyParm_playingLayout];
    }];
    
}

- (void)hn_setUpView {
    
    BaseTableView *tableView = [[BaseTableView alloc] initWithFrame:CGRectZero];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.backgroundColor = UIColor.clearColor;
    
    tableView.verticalOffsetForEmpty = kScaleWidth(150);
    tableView.emptyTitle = @"Ta还没有发动态哦";
    tableView.emptyTitleColor = kTitleColor999;
    tableView.emptyTitleFont = kGlobelRegularFont(14);
   
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:kHMD("tablecell")];

    [self.view addSubview:tableView];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    self.tableView = tableView;

    MJWeakSelf
    [self.tableView addHeaderRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf qyFunc_getData];
    }];
    [self.tableView addFooterRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf qyFunc_getData];
    }];
    
    self.headView = [[HomePageHeadView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(260))];
    self.tableView.tableHeaderView = self.headView;
    
    UIView *fttVue = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kSafeAreaBottomHeight)];
    tableView.tableFooterView = fttVue;
    self.footView = fttVue;

    
    UIButton *but = [UIButton new];
    but.backgroundColor = kLineColor;
    [fttVue addSubview:but];
    but.tag = 888;
    [but setImage:kIMAGEMake(kHMD("icon_release")) forState:UIControlStateNormal];

    [but.titleLabel setFont:kGlobelMediumFont(14)];
    [but setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [but setTitle:@" 发布动态" forState:UIControlStateNormal];
    but.hidden = true;
    but.whc_Size(kScaleWidth(215), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(50);
    kCornerViewBorderRadius(but, kScaleWidth(20), 0, [UIColor clearColor]);
    
    [but addTarget:self action:@selector(pushToVC) forControlEvents:UIControlEventTouchUpInside];
   
    
}

-(void)setQyParm_baseModel:(QYCLA_HomePageBaseModel *)qyParm_baseModel{
    _qyParm_baseModel = qyParm_baseModel;
    self.headView.qyParm_baseModel = self.qyParm_baseModel;
    
    if ([self.qyParm_baseModel.exists_technician_flg isEqualToString:@"Y"] && self.qyParm_baseModel.technician_list.count > 0) {
        CGRect frame  = self.headView.frame;
        CGFloat height = kScaleWidth(260) +  kScaleWidth(120)*self.qyParm_baseModel.technician_list.count/2 + kScaleWidth(54) + kScaleWidth(20);
        frame.size.height = height;
        self.headView.frame = frame;
        [self.tableView setTableHeaderView:self.headView];
    }
}

-(void)pushToVC{
    QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:publish animated:YES];
}

- (void)qyFunc_getData {
 
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("position")] = self.position;
    parameters[kHMD("pagesize")] = @"10";
    parameters[@"page"] = @(self.page);
    parameters[kHMD("user_posts_all")] = @"Y";

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSInteger pagetotal = [[data valueForKey:kHMD("pagetotal")] integerValue];
        NSArray *items = [data valueForKey:kHMD("items")];
        if (weakSelf.page == 1) {
            [weakSelf.qyParm_zoneModels removeAllObjects];
            weakSelf.tableView.mj_footer.hidden = NO;
        }
        
        if (items.count < 10) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        
        NSString *year = [[NSString qyFunc_getCurrentTimeStamp] qyFunc_returnDateFromTimeStampByDateFormat:kHMD("yyyy")];


        for (NSDictionary *dic in items) {
            
            HNZoneModel *qyParm_zoneModel = [HNZoneModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneLayout *layout = [[QYCLA_HNZoneLayout alloc] init];
            
            if ([qyParm_zoneModel.short_posts_id isEqualToString:weakSelf.qyParm_playingLayout.qyParm_zoneModel.short_posts_id]) {
                qyParm_zoneModel.isPlaying = YES;
                weakSelf.qyParm_playingLayout = layout;
                
            }
            [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
            [weakSelf.qyParm_zoneModels addObject:layout];
        }

        if (weakSelf.qyParm_zoneModels.count == 0 && [weakSelf.position isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            [weakSelf.view viewWithTag:888].hidden = false;
        }else{
            [weakSelf.view viewWithTag:888].hidden = true;
        }

        if (weakSelf.qyParm_zoneModels.count == 0) {
            weakSelf.footView.height = kSafeAreaBottomHeight + 60 + kScaleWidth(350);
        }else{
            weakSelf.footView.height = kSafeAreaBottomHeight + 60;
        }
        weakSelf.tableView.tableFooterView = weakSelf.footView;

        weakSelf.tableView.emptyViewStatus = EmptyViewStatusEmpty;
        [weakSelf.tableView reloadData];

    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        weakSelf.tableView.emptyViewStatus = EmptyViewStatusError;
        [weakSelf.tableView reloadData];
        
    } qyParm_endRefresh:^{
        [weakSelf.tableView endHeaderRefresh];
        [weakSelf.tableView endFooterRefresh];
        [weakSelf qyFunc_endRefresh];
    } showLoading:NO];
}

- (void)hn_getVoiceData:(BOOL)isUser_voice_flg {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("position")] = self.position;
    parameters[kHMD("pagesize")] = @"20";
    parameters[@"page"] = @(self.page);
    parameters[kHMD("user_posts_all")] = @"Y";
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = [[data valueForKey:kHMD("pagetotal")] integerValue];

        
        NSArray *items = [data valueForKey:kHMD("items")];

        
            [weakSelf.qyParm_zoneModels removeAllObjects];
        
        NSString *year = [[NSString qyFunc_getCurrentTimeStamp] qyFunc_returnDateFromTimeStampByDateFormat:kHMD("yyyy")];

        for (NSDictionary *dic in items) {
            
            HNZoneModel *qyParm_zoneModel = [HNZoneModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneLayout *layout = [[QYCLA_HNZoneLayout alloc] init];


            
            if ([qyParm_zoneModel.short_posts_id isEqualToString:weakSelf.qyParm_playingLayout.qyParm_zoneModel.short_posts_id]) {
                
                qyParm_zoneModel.isPlaying = YES;
                
                weakSelf.qyParm_playingLayout = layout;
                
            }
            [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
                [weakSelf.qyParm_zoneModels addObject:layout];
        }
        [weakSelf.tableView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf qyFunc_endRefresh];
    } showLoading:NO];
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    

    return self.qyParm_zoneModels.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneCell *cell = [QYCLA_HNZoneCell qyFunc_createCellWithTableView:tableView];
    
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    
    cell.qyParm_tagClickHandler = ^(id  _Nonnull model) {
        XZTagModel *qyParm_tagModel = model;
        [QYCLA_MGJRouter openURL:kHMD("PUSH-2") withUserInfo:@{kHMD("tag_id") : qyParm_tagModel.short_posts_tag_id} completion:nil];

    };
    
    MJWeakSelf
    cell.qyParm_clickHandler = ^(NSIndexPath * _Nonnull indexPath, QYCLA_HNZoneLayout * _Nonnull layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneCell * _Nonnull cell) {
        
        if (type == TTZZoneDetailViewClickAvatar) {
            
            if (weakSelf.qyParm_cannotClickPerson == NO) {
                
                if ([[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                    return ;
                }
                
                for (UIViewController *vc in weakSelf.navigationController.viewControllers) {
                    
                    if ([vc isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                        QYCLA_HomePageBaseController *personData = (QYCLA_HomePageBaseController *)vc;
                        kLog(@"---%@", personData.user_id);
                        if ([personData.user_id isEqualToString:weakSelf.position]) {
                            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController popToViewController:personData animated:YES];
                            return ;
                        }
                    }
                }
                
                QYCLA_HomePageBaseController *personData = [[QYCLA_HomePageBaseController alloc] init];
                personData.user_id = layout.qyParm_zoneModel.user_id;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:personData animated:YES];
            }
            
            
        } else if (type == TTZZoneDetailViewClickMore) {
            
            [weakSelf ttz_showPopViewWithIndexPath:indexPath layout:layout cell:cell];
            
        } else if (type == TTZZoneDetailViewClickLike) {
            [weakSelf ttz_followWithIndexPath:indexPath layout:layout cell:cell];
        } else if (type == TTZZoneDetailViewClickVoice) {
            [weakSelf qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
        } else if (type == TTZZoneDetailViewClickGift) {
            [weakSelf hn_sendGift:layout.qyParm_zoneModel];
        }
        
        
        
        
    };
    
    return cell;
    
}

- (void)hn_sendGift :(HNZoneModel*)qyParm_listZoneModel{
    if (self.qyParm_giftBlock) {
        self.qyParm_giftBlock(qyParm_listZoneModel);
    }
}

- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
  
    
    if ([QYCLA_CZHAudioPlayer shareInstance].isPlaying == YES) {
        
        if (layout.qyParm_zoneModel.isPlaying == YES) {
            
            [self qyFunc_pauseWithLayout:layout];
            
        } else {
            
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
            
            [self qyFunc_playWithLayout:layout];
            
        }
    } else {
        [self qyFunc_playWithLayout:layout];
    }
    [QYCLA_MGJRouter openURL:kHMD("voice_stop1")];

    [QYCLA_MGJRouter openURL:kHMD("voice_stop3")];

}

- (void)qyFunc_playWithLayout:(QYCLA_HNZoneLayout *)layout {
    NSInteger index = [self.qyParm_zoneModels indexOfObject:layout];
    
    self.qyParm_playingLayout = layout;
    
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    
    qyParm_listModel.isPlaying = YES;
    
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    
    NSInteger sectin = 0;
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    
    

    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        MJWeakSelf

        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:layout.qyParm_zoneModel.short_posts_voice_url qyParm_finishPlayingHandler:^{
            [weakSelf qyFunc_pauseWithLayout:weakSelf.qyParm_playingLayout];
        }];
        
    });
}


- (void)qyFunc_pauseWithLayout:(QYCLA_HNZoneLayout *)layout {
    NSInteger index = [self.qyParm_zoneModels indexOfObject:layout];
    
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    
    qyParm_listModel.isPlaying = NO;
    
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    
    
    NSInteger sectin = 0;
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
    self.qyParm_playingLayout = nil;
    
}
- (void)qyFunc_pauseWithLayout2:(QYCLA_HNZoneLayout *)layout {
    NSInteger index = [self.qyParm_zoneModels indexOfObject:layout];
    
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    
    qyParm_listModel.isPlaying = NO;
    
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    
    
    NSInteger sectin = 0;
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:sectin]];
    
    
    self.qyParm_playingLayout = nil;
    
}



- (void)ttz_showPopViewWithIndexPath:(NSIndexPath *)indexPath layout:(QYCLA_HNZoneLayout *)layout cell:(QYCLA_HNZoneCell *)cell {
    [QYCLA_CommonRequestManager qyFunc_requestZoneWithUser_id:layout.qyParm_zoneModel.user_id posts_id:layout.qyParm_zoneModel.short_posts_id byView:cell.containerView.qyParm_moreButton];
}


- (void)ttz_followWithIndexPath:(NSIndexPath *)indexPath layout:(QYCLA_HNZoneLayout *)layout cell:(QYCLA_HNZoneCell *)cell {
    
    HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("posts_id")] = qyParm_zoneModel.short_posts_id;


    if (qyParm_zoneModel.posts_like_id == YES) {
        parameters[kHMD("is_like")] = @"N";




    } else {
        parameters[kHMD("is_like")] = @"Y";




    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/like") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSInteger count = [qyParm_zoneModel.short_posts_like_num integerValue];
        
        if (qyParm_zoneModel.posts_like_id == YES) {
            count--;
        } else {
            count++;
        }
        
        qyParm_zoneModel.short_posts_like_num = [NSString stringWithFormat:kHMD("%ld"), count];


        
        qyParm_zoneModel.posts_like_id = !qyParm_zoneModel.posts_like_id;
        
        [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
        
        [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}



- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
 
    if ([self.qyParm_user_voice_flg isEqualToString:@"Y"]) {
        return;
    }
    __block QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    
    __block HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    
    qyParm_zoneModel.isPlaying = NO;
    QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
    qyParm_detail.qyParm_posts_id = qyParm_zoneModel.short_posts_id;
    qyParm_detail.qyParm_listZoneModel = qyParm_zoneModel;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_detail animated:YES];
    kLog(@"----qyParm_zoneModel=%@", qyParm_zoneModel);
    
    
    MJWeakSelf
    qyParm_detail.qyParm_returnHandler = ^(HNZoneModel * _Nonnull newestZoneModel) {
        kLog(@"----newestZoneModel=%@", newestZoneModel);
        qyParm_zoneModel.showAllText = NO;
        qyParm_zoneModel.isPlaying = NO;
        qyParm_zoneModel.posts_like_id = newestZoneModel.posts_like_id;
        qyParm_zoneModel.short_posts_watch_num = newestZoneModel.short_posts_watch_num;
        qyParm_zoneModel.short_posts_collect_num = newestZoneModel.short_posts_collect_num;
        qyParm_zoneModel.short_posts_like_num = newestZoneModel.short_posts_like_num;
        qyParm_zoneModel.short_posts_comment_num = newestZoneModel.short_posts_comment_num;
        qyParm_zoneModel.short_posts_gift_num = newestZoneModel.short_posts_gift_num;
        
        [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
        
        [weakSelf.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
    
    qyParm_detail.qyParm_deleteHandler = ^{
     
        [weakSelf.qyParm_zoneModels removeObject:layout];
        [weakSelf.tableView reloadData];
        
    };
    
    
    
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_zoneModels.count == 0) {
        return CGFLOAT_MIN;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    return layout.cellHeight + kScaleWidth(6);
}



- (void)dealloc {
    
}






- (NSMutableArray *)qyParm_zoneModels {
    
    if (!_qyParm_zoneModels) {
        _qyParm_zoneModels = [NSMutableArray array];
    }
    
    return _qyParm_zoneModels;
}




- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}


- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self qyFunc_getData];
}

- (void)qyFunc_endRefresh {
    if (self.qyParm_refreshEndHandler) {
        self.qyParm_refreshEndHandler();
    }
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

@end
