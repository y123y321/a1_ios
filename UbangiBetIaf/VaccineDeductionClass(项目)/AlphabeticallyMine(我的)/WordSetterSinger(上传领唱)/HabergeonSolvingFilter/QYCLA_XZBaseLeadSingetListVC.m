
#import "QYCLA_XZBaseLeadSingetListVC.h"
#import "QYCLA_XZLeadChorusCell.h"
#import "QYCLA_XZChallengeLCell.h"
#import "QYCLA_XZSeletedSingerVC.h"
#import "UIScrollView+EmptyDataSet.h"

#import "QYCLA_UserCertificationController.h"

@interface QYCLA_XZBaseLeadSingetListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) NSMutableArray *qyParm_leadDataArr;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)();

@property (nonatomic, assign) NSInteger page;


@property (nonatomic, assign) BOOL qyParm_isEdit;

@end

@implementation QYCLA_XZBaseLeadSingetListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navTitle = self.titleName;
    
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    self.view.backgroundColor = [UIColor clearColor];
    
    if (self.type == LeadSingerTypeMusic || self.type == LeadSingerTypeSinger) {
        self.gk_navBackgroundColor = [UIColor clearColor];
        self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    }
    
    if (self.type == LeadSingerTypeWait) {
        [self.tableView registerClass:[QYCLA_XZLeadChorusCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZLeadChorusCell")];


        UIButton *button = [self creatBtn];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
            [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
                make.left.right.bottom.equalTo(self.view);
                make.bottom.equalTo(button.mas_top).offset(-kMargin15);
                make.top.mas_equalTo(kNavigationBarHeight);
            }];
            
        });
        
    } else if (self.type == LeadSingerTypeGetOn) {
        [self.tableView registerClass:[QYCLA_XZChallengeLCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZChallengeLCell")];


        [self qyFunc_setUpRefresh];
    } else {
        self.view.backgroundColor = [UIColor whiteColor];
        UIImageView *qyParm_bgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_bg_recording")]];

        qyParm_bgView.contentMode = UIViewContentModeScaleAspectFill;
        [self.view addSubview:qyParm_bgView];
        
   
        
        [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.mas_equalTo(kNavigationBarHeight);
        }];
        
        [self.tableView registerClass:[QYCLA_XZLeadChorusCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZLeadChorusCell")];


    }
    
    self.page = 1;
    
    [self initData];



}

- (void)back {
    [self.navigationController popViewControllerAnimated:true];
}

- (void)initData {
    
    NSString *category = @"";




    
    switch (self.type) {
        case LeadSingerTypeWait:
            category = kHMD("no_leader");

            break;
        case LeadSingerTypeGetOn:
            category = kHMD("my_challenge");

            break;
        case LeadSingerTypeMusic:
            category = kHMD("music");

            break;
        case LeadSingerTypeSinger:
            category = kHMD("singer");

            break;
        default:
            break;
    }
    
    NSMutableDictionary *qyParm_dict = @{}.mutableCopy;
    qyParm_dict[@"category"] = category;



    qyParm_dict[@"page"] = @(self.page);


    if (self.qyParm_musicId > 0) {
        qyParm_dict[kHMD("music_id")] = @(self.qyParm_musicId);

    }
    
    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/detailList") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        if (self.page == 1) {
            [weakSelf.qyParm_leadDataArr removeAllObjects];
        }
        NSArray *list = [[responseObject objectForKey:@"d"] objectForKey:@"list"];




        [weakSelf.qyParm_leadDataArr addObjectsFromArray:[NSArray yy_modelArrayWithClass:[QYCLA_LeadModel class] json:list.yy_modelToJSONString]];
        [weakSelf.tableView reloadData];
        
        if (self.qyParm_isEdit) {
            [weakSelf.tableView scrollToRow:0 inSection:0 atScrollPosition:(UITableViewScrollPositionNone) animated:true];
            self.qyParm_isEdit = false;
        }
        
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
        
        if (list.count < qyParm_MCOListMaxcount) {
            if (list.count == 0) self.page--;
            [self.tableView.mj_footer endRefreshing];
        }
        [self.tableView.mj_footer endRefreshing];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self.tableView.mj_footer endRefreshing];
        if (self.qyParm_refreshEndHandler) {
            self.qyParm_refreshEndHandler();
        }
        
    } showLoading:true];
    
}

- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    self.page = 1;
    [self initData];
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self initData];
    }];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    MJWeakSelf;
    if (self.type == LeadSingerTypeWait) {
        QYCLA_XZLeadChorusCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZLeadChorusCell")];


        cell.index = indexPath.row;
        cell.qyParm_leadModel = self.qyParm_leadDataArr[indexPath.row];
        cell.addAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
            [weakSelf addSingerModel:qyParm_leadModel];
        };
        return cell;
    } else if (self.type == LeadSingerTypeGetOn) {
        
        QYCLA_XZChallengeLCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZChallengeLCell")];


        cell.index = indexPath.row;
        cell.qyParm_leadModel = self.qyParm_leadDataArr[indexPath.row];
        cell.qyParm_delAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
            [weakSelf delSingerModel:qyParm_leadModel];
        };
        cell.qyParm_challengeAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
            
            if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
                [Toast showTipsViewWithString:@"需要退出房间才可以进行录制~"];
                return;
            }
            
            QYCLA_XZSeletedSingerVC *vc = [[QYCLA_XZSeletedSingerVC alloc] init];
            vc.qyParm_isChange = true;
            vc.qyParm_leadModel = weakSelf.qyParm_leadDataArr[indexPath.row];
            vc.qyParm_upDateAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
                if (weakSelf.qyParm_leadDataArr.count > 0) {
                    weakSelf.qyParm_isEdit = true;
                    weakSelf.page = 1;
                }
            };
            vc.qyParm_delAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
                [weakSelf.qyParm_leadDataArr removeObject:qyParm_leadModel];
                [weakSelf.tableView reloadData];
            };
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
            
        };
        return cell;
    } else {
        QYCLA_XZLeadChorusCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZLeadChorusCell")];


        cell.index = indexPath.row;
        cell.qyParm_leadModel = self.qyParm_leadDataArr[indexPath.row];
        cell.addAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
            [weakSelf addSingerModel:qyParm_leadModel];
        };
        return cell;
    }
    
    return [UITableViewCell new];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.qyParm_leadDataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    MJWeakSelf;
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        [Toast showTipsViewWithString:@"需要退出房间才可以进行录制~"];
        return;
    }
    
    QYCLA_XZSeletedSingerVC *vc = [[QYCLA_XZSeletedSingerVC alloc] init];
    vc.qyParm_leadModel = self.qyParm_leadDataArr[indexPath.row];
    vc.qyParm_delAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
        [weakSelf.qyParm_leadDataArr removeObject:qyParm_leadModel];
        [weakSelf.tableView reloadData];
    };
    vc.qyParm_upDateAction = ^(QYCLA_LeadModel * _Nonnull qyParm_leadModel) {
        if (weakSelf.qyParm_leadDataArr.count > 0) {
            self.qyParm_isEdit = true;
            weakSelf.page = 1;
        }
    };
    
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:true];
}

- (void)cheakCerType {
    
    kWeakObj(self);
    [QYCLA_YZEGlobalTool qyFunc_showTitle:@"温馨提示" content:@"实名认证通过后才能领唱歌曲哦~" leftTitle:@"取消" rightRititle:@"确定" rightAction:^{
        kStrongObj(self);
        QYCLA_UserCertificationController * vc = [[QYCLA_UserCertificationController alloc] init];
        [self.navigationController pushViewController:vc animated:true];
    }];
    
    return;
}

- (void)addSingerModel:(QYCLA_LeadModel *)model {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/get") pamameters:@{kHMD("music_question_id") : model.music_question_id} qySucHandler:^(id  _Nonnull responseObject) {

        [Toast showTipsViewWithString:@"已添加到【我的挑战】"];
        model.music_lead_id = [QYCLA_UserDefaults qyFunc_getUserModel].user_id.intValue;
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
    
}

- (void)delSingerModel:(QYCLA_LeadModel *)model {
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/music/delMyChallenge") pamameters:@{kHMD("music_question_id") : model.music_question_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        [Toast showTipsViewWithString:@"已从【我的挑战】删除"];
        [self.qyParm_leadDataArr removeObject:model];
        [self.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:true];
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.rowHeight = kScaleWidth(130);
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 10)];
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.showsVerticalScrollIndicator = false;
        [self.view addSubview:_tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.view);
            make.top.mas_equalTo(kNavigationBarHeight);
        }];
    }
    return _tableView;
}

- (NSMutableArray *)qyParm_leadDataArr {
    if (!_qyParm_leadDataArr) {
        _qyParm_leadDataArr = @[].mutableCopy;
    }
    return _qyParm_leadDataArr;
}

- (UIButton *)creatBtn {
    
    MJWeakSelf;
    UIButton *creatBtn = [[UIButton alloc] init];
    [creatBtn setBackgroundImage:[UIImage imageNamed:kHMD("icon_leader_bg")] forState:(UIControlStateNormal)];

    [creatBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    [creatBtn setTitle:@"换一批" forState:(UIControlStateNormal)];
    creatBtn.titleLabel.font = kGlobelMediumFont(14);
    [creatBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf initData];
    }];
    [self.view addSubview:creatBtn];
    
    [creatBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.view);
        make.bottom.offset(-(kSafeAreaBottomHeight + kMargin15));
    }];
    
    
    return creatBtn;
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

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (void)listDidAppear {
    if (self.type == LeadSingerTypeGetOn) {
        [self initData];
    }
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"空空的没有数据哦~";
    
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = [UIColor whiteColor];
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}


@end
