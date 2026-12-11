
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_HNZoneCell.h"
#import "QYCLA_HNZoneDetailPageController.h"
#import "QYCLA_HomePageBaseController.h"

#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagMainVC.h"

@interface QYCLA_HNZoneCategoryController ()
@property (nonatomic, strong) NSMutableArray *qyParm_zoneModels;
@property (nonatomic, strong) QYCLA_HNZoneLayout *qyParm_playingLayout;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)();

@end

@implementation QYCLA_HNZoneCategoryController

- (void)qyFunc_viewWillAppear {
    
}
- (void)viewToTop {
    [self.tableView scrollToTop];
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
    self.view.backgroundColor = [UIColor clearColor];
    
    self.page = 1;

    [self hn_setUpView];
    
    self.tableView.backgroundColor = [UIColor clearColor];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self hn_showEmptyStatusWithNetworkStatus:YES];
    
    [self qyFunc_getData];
        
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(statusBarAction:) name:kHMD("statusBarTappedNotification") object:nil];


}

- (void)statusBarAction:(NSNotification *)noti{
    if (self.qyParm_zoneModels.count == 0){
        return;
    }
    
    NSIndexPath* indexPat = [NSIndexPath indexPathForRow:0 inSection:0];
    [self.tableView scrollToRowAtIndexPath:indexPat atScrollPosition:UITableViewScrollPositionBottom animated:YES];
    
    MJWeakSelf;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (weakSelf.qyParm_topAction) {
            weakSelf.qyParm_topAction();
        }
    });
}



- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self qyFunc_getData];
}


- (void)hn_setUpView {
    
    self.qyParm_associatedScollView = self.tableView;
    [self.view addSubview:self.tableView];
}


- (void)qyFunc_updateNewestData {
    self.page = 1;
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("position")] = self.position;
    parameters[kHMD("pagesize")] = @"20";
    parameters[@"page"] = @(self.page);


    if (self.qyParm_search_key.isNotBlank) {
        parameters[kHMD("search_key")] = self.qyParm_search_key;

    }
    
    if (self.qyParm_tag_id.isNotBlank) {
        parameters[kHMD("tag_id")] = self.qyParm_tag_id;

    }
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *data = [responseObject valueForKey:@"d"];
        NSInteger pagetotal = [[data valueForKey:kHMD("pagetotal")] integerValue];
        NSArray *items = [data valueForKey:kHMD("items")];

        
        
        if (self.page == 1) {
            
            [self.qyParm_zoneModels removeAllObjects];
            self.tableView.mj_footer.hidden = NO;
        }
        
        if (items.count < 20) {
            self.tableView.mj_footer.hidden = true;
        }else{
            self.tableView.mj_footer.hidden = false;
        }

        for (NSDictionary *dic in items) {
            
            HNZoneModel *qyParm_zoneModel = [HNZoneModel qyFunc_modelWithJson:dic];
            
            QYCLA_HNZoneLayout *layout = [[QYCLA_HNZoneLayout alloc] init];
            
            if ([qyParm_zoneModel.short_posts_id isEqualToString:self.qyParm_playingLayout.qyParm_zoneModel.short_posts_id]) {
                
                qyParm_zoneModel.isPlaying = YES;
                
                self.qyParm_playingLayout = layout;
                
            }
            
            [layout qyFunc_layoutWithZoneModel:qyParm_zoneModel];
            
            [self.qyParm_zoneModels addObject:layout];
            
        }
        
        [self.tableView reloadData];
        
        [self hn_showEmptyStatusWithNetworkStatus:YES];
        
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        [self hn_showEmptyStatusWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self hn_showEmptyStatusWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
        [self qyFunc_endRefresh];
    } showLoading:NO];
    
}

- (void)qyFunc_endRefresh {
    
    
}

- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNull display:self.qyParm_zoneModels.count > 0 ? NO : YES qyParm_startY:kScaleWidth(150) networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.qyParm_zoneModels.count;
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HNZoneCell *cell = [QYCLA_HNZoneCell qyFunc_createCellWithTableView:tableView];
    
    if (self.qyParm_zoneModels.count == 0) {
        return cell;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    
    kWeakObj(self);
    cell.qyParm_clickHandler = ^(NSIndexPath * _Nonnull indexPath, QYCLA_HNZoneLayout * _Nonnull layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneCell * _Nonnull cell) {
        kStrongObj(self);
        
//        if (type == TTZZoneDetailViewClickChange) { // 展开&收起
//            
//            HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
//            qyParm_listModel.isPlaying = YES;
//            [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
//            
//            [self.tableView reloadData];
//            
//        }else
            if (type == TTZZoneDetailViewClickAvatar) {
            
            if (self.qyParm_cannotClickPerson == NO) {
                
                if ([[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                    return ;
                }
                
                for (UIViewController *vc in self.navigationController.viewControllers) {
                    
                    if ([vc isKindOfClass:[QYCLA_HomePageBaseController class]]) {
                        QYCLA_HomePageBaseController *personData = (QYCLA_HomePageBaseController *)vc;
                        kLog(@"---%@", personData.user_id);
                        if ([personData.user_id isEqualToString:self.position]) {
                            [self.navigationController popToViewController:personData animated:YES];
                            return ;
                        }
                    }
                }
                
                QYCLA_HomePageBaseController *personData = [[QYCLA_HomePageBaseController alloc] init];
                personData.user_id = layout.qyParm_zoneModel.user_id;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:personData animated:YES];
            }
            
            
        } else if (type == TTZZoneDetailViewClickMore) {
            
            [self ttz_showPopViewWithIndexPath:indexPath layout:layout cell:cell];
            
        } else if (type == TTZZoneDetailViewClickLike) {
            [self ttz_followWithIndexPath:indexPath layout:layout cell:cell];
            
        } else if (type == TTZZoneDetailViewClickVoice) {
            [self qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
        } else if (type == TTZZoneDetailViewClickGift) {
            [self hn_sendGift:layout.qyParm_zoneModel];
        }
    };
    
    cell.qyParm_tagClickHandler = ^(id  _Nonnull model) {
        XZTagModel *qyParm_tagModel = model;
        QYCLA_XZZoneTagMainVC *vc = [[QYCLA_XZZoneTagMainVC alloc] init];
        vc.qyParm_tag_id = qyParm_tagModel.short_posts_tag_id;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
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
}

- (void)qyFunc_playWithLayout:(QYCLA_HNZoneLayout *)layout {
    
    NSInteger index = [self.qyParm_zoneModels indexOfObject:layout];
    
    self.qyParm_playingLayout = layout;
    
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    
    qyParm_listModel.isPlaying = YES;
    
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    
    
    
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        
        kWeakObj(self);
        [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:layout.qyParm_zoneModel.short_posts_voice_url qyParm_finishPlayingHandler:^{
            kStrongObj(self);
            [self qyFunc_pauseWithLayout:self.qyParm_playingLayout];
        }];
        
    });
}


- (void)qyFunc_pauseWithLayout:(QYCLA_HNZoneLayout *)layout {
    
    NSInteger index = [self.qyParm_zoneModels indexOfObject:layout];
    
    HNZoneModel *qyParm_listModel = layout.qyParm_zoneModel;
    
    qyParm_listModel.isPlaying = NO;
    
    [layout qyFunc_layoutWithZoneModel:qyParm_listModel];
    
    QYCLA_HNZoneCell *cell = (QYCLA_HNZoneCell *)[self.tableView cellForRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:[NSIndexPath indexPathForRow:index inSection:0]];
    
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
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
    
    __block QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    __block HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    
    qyParm_zoneModel.isPlaying = NO;
    QYCLA_HNZoneDetailPageController *qyParm_detail = [[QYCLA_HNZoneDetailPageController alloc] init];
    qyParm_detail.qyParm_posts_id = qyParm_zoneModel.short_posts_id;
    qyParm_detail.qyParm_listZoneModel = qyParm_zoneModel;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qyParm_detail animated:YES];
    kLog(@"----qyParm_zoneModel=%@", qyParm_zoneModel);
    
    
    kWeakObj(self);
    qyParm_detail.qyParm_returnHandler = ^(HNZoneModel * _Nonnull newestZoneModel) {
        kStrongObj(self);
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
        
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
    
    qyParm_detail.qyParm_deleteHandler = ^{
        kStrongObj(self);
        [self.qyParm_zoneModels removeObject:layout];
        [self.tableView reloadData];
    };
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_zoneModels.count == 0) {
        return CGFLOAT_MIN;
    }
    QYCLA_HNZoneLayout *layout = self.qyParm_zoneModels[indexPath.row];
    return layout.cellHeight - kScaleWidth(2);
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
- (UITableView *)tableView{
    if (!_tableView) {
        
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        [tableView qyFunc_contentInsetAdjustmentBehavior];
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        
        tableView.tableFooterView = [[UIView alloc] init];
        
        
        kWeakObj(self);
        
        tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
            
            kStrongObj(self);
            self.page = 1;
            [self qyFunc_getData];
            
        }];
        
        tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
            kStrongObj(self);
            
            self.page++;
            [self qyFunc_getData];
            
        }];

        
        _tableView = tableView;

    }
    return _tableView;
}

@end
