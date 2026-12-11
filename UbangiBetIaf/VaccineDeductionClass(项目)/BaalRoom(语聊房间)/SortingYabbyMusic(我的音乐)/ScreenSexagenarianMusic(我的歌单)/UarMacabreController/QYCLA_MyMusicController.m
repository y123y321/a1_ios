
#import "QYCLA_MyMusicController.h"
#import "QYCLA_AddMusicController.h"
#import "QYCLA_MyMusicHeaderView.h"
#import "QYCLA_MyMusicCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_VoiceRoomMusicTool.h"
@interface QYCLA_MyMusicController ()<UITableViewDataSource, UITableViewDelegate, YZEMyMusicHeaderViewDelegate>
@property (nonatomic, weak) UIButton *qyParm_clearButton;
@property (nonatomic, weak) QYCLA_MyMusicHeaderView *qyParm_headerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) UIButton *addButton;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSTimer *qyParm_musicTimer;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
@property (nonatomic, assign) BOOL qyParm_isTouchNext;
@end

@implementation QYCLA_MyMusicController



- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kColor(0xffffff);
    
    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_addNotification];
    
    [self qyFunc_getData];
}

- (void)qyFunc_getData {
    
    [self.dataSourceArray removeAllObjects];
    
    NSArray *qyParm_listArray = [QYCLA_UserDefaults qyFunc_getAddedMusicList];

   
    for (NSInteger i = 0; i < qyParm_listArray.count; i ++) {
        QYCLA_AddMusicModel *model = qyParm_listArray[i];
        
        if ([model.musicPath isEqualToString:[QYCLA_UserDefaults qyFunc_getMusicModel].currentMusicPath]) {
            
            model.isSelect = YES;
           
            self.qyParm_selectIndexPath = [NSIndexPath indexPathForRow:i inSection:0];
            
            [self.qyParm_headerView qyFunc_updateMusicName:model.musicName];
        }
    }
    
    [self.dataSourceArray addObjectsFromArray:qyParm_listArray];
    
    [self.tableView reloadData];
    
    if (self.dataSourceArray.count > 0 && self.qyParm_selectIndexPath != nil && [QYCLA_UserDefaults qyFunc_getMusicModel].status == YZEMyMusicPlaying) {
        
        [self qyFunc_addMusicTimer];
        
        
        
    }
    
    self.qyParm_clearButton.hidden = !self.dataSourceArray.count;
    
}


- (void)qyFunc_addNotification {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_didFinishPlaying) name:qyParm_MCOMusicPlayerDidFinishPlayingNotification object:nil];
    
}

- (void)eiliao_setUpNavigationBar {
    
    
    self.gk_navTitle = @"我的歌单";
    
    UIBarButtonItem *clearItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_clear) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"清空"];
    self.gk_navRightBarButtonItem = clearItem;
    self.qyParm_clearButton = clearItem.customView;
    
}

- (void)qyFunc_setUpView {
    
    QYCLA_MyMusicHeaderView *qyParm_headerView = [[QYCLA_MyMusicHeaderView alloc] init];
    qyParm_headerView.delegate = self;
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = kScaleWidth(47);
    tableView.separatorColor = kLineAlphaColor(0.5);
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [self.view addSubview:tableView];
    self.tableView = tableView;
    
    tableView.tableFooterView = [UIView new];
    
    UIButton *addButton = [[UIButton alloc] init];
    addButton.backgroundColor = kThemeColor;
    [addButton setTitle:@"添加歌曲" forState:UIControlStateNormal];
    [addButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    addButton.titleLabel.font = kGlobelMediumFont(14);
    [addButton addTarget:self action:@selector(qyFunc_addMusic) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:addButton];
    self.addButton = addButton;
    
    

    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_MyMusicCell *cell = [QYCLA_MyMusicCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_AddMusicModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
 
    if (self.qyParm_selectIndexPath == indexPath && self.qyParm_isTouchNext == NO) {
        return;
    }
    
    self.qyParm_isTouchNext = NO;
    
    for (QYCLA_AddMusicModel *model in self.dataSourceArray) {
        model.isSelect = NO;
    }
   
    QYCLA_AddMusicModel *selectModel = self.dataSourceArray[indexPath.row];
    selectModel.isSelect = YES;
    
    [self.tableView reloadData];
    
    self.qyParm_selectIndexPath = indexPath;

    [self qyFunc_addMusicTimer];
    
    
    [self qyFunc_muteLoacal:NO];
    
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_playMusicWithIndex:indexPath.row];
    
    [self.qyParm_headerView qyFunc_updateMusicName:selectModel.musicName];

    [self.qyParm_headerView qyFunc_updateHeaderViewData];

    [self viewDidLayoutSubviews];
   
}

- (void)qyFunc_muteLoacal:(BOOL)mute {
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
 
    if (mute == YES) {
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer pause];
        musicModel.status = YZEMyMusicPause;
    } else {
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer resume];
         musicModel.status = YZEMyMusicPlaying;
    }
    [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
}


- (void)qyFunc_addMusicTimer {
    
    
    
    if (!self.qyParm_musicTimer) {
        self.qyParm_musicTimer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(qyFunc_timerAction) userInfo:nil repeats:YES];
        [[NSRunLoop mainRunLoop] addTimer:self.qyParm_musicTimer forMode:NSRunLoopCommonModes];
    }
    
}

- (void)qyFunc_timerAction {
    
    [self.qyParm_headerView qyFunc_updateCurrentTime];
    
}

- (void)qyFunc_removeMusicTimer {
    
  
    
    
    if (self.qyParm_musicTimer) {
        [self.qyParm_musicTimer invalidate];
        self.qyParm_musicTimer = nil;
    }
}


- (void)qyFunc_didTouchToPlayWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView {
    
    if (self.dataSourceArray.count <= 0) {
        [Toast showTipsViewWithString:@"请添加歌曲!"];
        QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
        musicModel.status = YZEMyMusicStop;
        [QYCLA_UserDefaults qyFunc_storeMusicModel:musicModel];
        [qyParm_headerView qyFunc_updateHeaderViewData];
        return;
    }
    
    if (self.qyParm_selectIndexPath == nil) {
        
        self.qyParm_isTouchNext = YES;
        
        self.qyParm_selectIndexPath = [NSIndexPath indexPathForRow:0 inSection:0];
        
        [self tableView:self.tableView didSelectRowAtIndexPath:self.qyParm_selectIndexPath];
        
         return;
    }

    [self qyFunc_muteLoacal:NO];
    
    QYCLA_MyMusicModel *musicModel = [QYCLA_UserDefaults qyFunc_getMusicModel];
    
    
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_musicPlayer loadResource:musicModel.currentMusicPath callback:^(int errorCode) {
        
    }];

    
    [self.tableView reloadData];

    [self qyFunc_addMusicTimer];
    
}

- (void)qyFunc_didTouchToPauseWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView {
    
    [self qyFunc_muteLoacal:YES];
    
    [self.tableView reloadData];
    
    [self qyFunc_removeMusicTimer];
}


- (void)qyFunc_didTouchDownProgressWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView {
    [self qyFunc_removeMusicTimer];
}

- (void)qyFunc_didTouchUpProgressWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView {
    [self qyFunc_addMusicTimer];
}

- (void)qyFunc_didTouchNextWithHeaderView:(QYCLA_MyMusicHeaderView *)qyParm_headerView {
    
    [self qyFunc_playNextWithDeleteStatus:NO];
   
}


- (void)qyFunc_didFinishPlaying {

    [self qyFunc_getData];
   
}

- (void)qyFunc_clear {
    

    NSArray *qyParm_listArray = [QYCLA_UserDefaults qyFunc_getMusicList];
    
    for (QYCLA_AddMusicModel *addedModel in self.dataSourceArray) {
        
        for (QYCLA_AddMusicModel *model in qyParm_listArray) {
            
            if ([addedModel.musicPath isEqualToString:model.musicPath]) {
                
                model.isAdd = NO;
            }
        }
    }
    [QYCLA_UserDefaults qyFunc_storeMusicList:qyParm_listArray];
    
    [self.dataSourceArray removeAllObjects];
    
    [QYCLA_UserDefaults qyFunc_storeAddedMusicList:self.dataSourceArray];

    [self.tableView reloadData];
    
    [self qyFunc_updatePlayingStatus];
    
}



- (void)qyFunc_addMusic {
    
    QYCLA_AddMusicController *addMusic = [[QYCLA_AddMusicController alloc] init];
    [self.navigationController pushViewController:addMusic animated:YES];
    
    kWeakObj(self);
    addMusic.qyParm_updateHandler = ^(QYCLA_AddMusicModel * _Nonnull qyParm_addModel) {
        kStrongObj(self);
        
        if (qyParm_addModel.isAdd == YES) {
            
            [self.dataSourceArray addObject:qyParm_addModel];
            
             dispatch_async(dispatch_get_main_queue(), ^{
                  [self.tableView reloadData];
             });
        } else {
           
            
            NSMutableArray *array = [NSMutableArray arrayWithArray:self.dataSourceArray];
            
            
            for (QYCLA_AddMusicModel *qyParm_listModel in array) {
                
                if ([qyParm_listModel.musicPath isEqualToString:qyParm_addModel.musicPath] ) {
                    
                    [self.dataSourceArray removeObject:qyParm_listModel];
                    
                    dispatch_async(dispatch_get_main_queue(), ^{
                         [self.tableView reloadData];
                    });
                    if (qyParm_listModel.isSelect == YES) {
                        dispatch_async(dispatch_get_main_queue(), ^{
                             [self qyFunc_playNextWithDeleteStatus:YES];
                        });

                        
                    } 
                    
                    break;
                }
                
            }
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.qyParm_clearButton.hidden = !self.dataSourceArray.count;
        });

    };
    
}


- (void)qyFunc_updatePlayingStatus {
    
    self.qyParm_selectIndexPath = nil;
    
    self.qyParm_clearButton.hidden = !self.dataSourceArray.count;
    
 
    [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_musicDidStop];
    
    
    [self.qyParm_headerView qyFunc_updateHeaderViewData];
    
    [self.qyParm_headerView qyFunc_updateMusicName:@""];




    
    [self viewDidLayoutSubviews];
    
}


- (void)qyFunc_playNextWithDeleteStatus:(BOOL)isDelete {
    
    if (self.dataSourceArray.count <= 0) {
        
        if (isDelete == NO) {
            [Toast showTipsViewWithString:@"请添加歌曲!"];
        }
        [self qyFunc_updatePlayingStatus];
        return;
    }
    
    if (self.qyParm_selectIndexPath == nil) {
        
        self.qyParm_isTouchNext = YES;
        
        self.qyParm_selectIndexPath = [NSIndexPath indexPathForRow:0 inSection:0];
        
        [self tableView:self.tableView didSelectRowAtIndexPath:self.qyParm_selectIndexPath];
        
        return;
    }
    
    if (isDelete == YES) {
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_deleteCurrentPlayNextMusic];
    } else {
        [[QYCLA_VoiceRoomMusicTool shareInstance] qyFunc_nextMusic];
    }

    [self qyFunc_getData];
    
    
}



- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
        
        [self qyFunc_removeMusicTimer];
        
    }
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat headerViewX = self.view.left;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width;
    CGFloat qyParm_headerViewH = kScaleWidth(122);
    
    if ([QYCLA_UserDefaults qyFunc_getMusicModel].status != YZEMyMusicStop) {
       qyParm_headerViewH = kScaleWidth(177);
    }
    
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat addButtonH = kScaleWidth(35);
    CGFloat addButtonX = kMargin16;
    CGFloat addButtonY = self.view.height - addButtonH - kScaleWidth(50) - kSafeAreaBottomHeight;
    CGFloat addButtonW = self.view.width - addButtonX * 2;
    self.addButton.frame = CGRectMake(addButtonX, addButtonY, addButtonW, addButtonH);
    [self.addButton qyFunc_cornerAllCornersWithCornerRadius:self.addButton.height * 0.5];
    
    
    CGFloat tableViewX = self.view.left;
    CGFloat tableViewW = self.view.width;
    CGFloat tableViewY = self.qyParm_headerView.bottom;
    CGFloat tableViewH = addButtonY - tableViewY;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
    
}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    self.qyParm_headerView.delegate = nil;
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
