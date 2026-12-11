
#import "QYCLA_XZConfessionDetailVC.h"
#import "QYCLA_HNZoneInputController.h"
#import "QYCLA_XZConfessionDetailHeaderView.h"
#import "HNZoneDetailModel.h"
#import "QYCLA_HNZoneDetailCommentLayout.h"
#import "HNZoneModel.h"
#import "QYCLA_XZCommentCell.h"
#import "QYCLA_XZConDetailCommentLayout.h"
#import "QYCLA_XZConfessionComDetailVC.h"
#import "QYCLA_ConfessionModel.h"
#import "QYCLA_XZTimeCountdown.h"
#import "LEEAlert.h"
#import "QYCLA_XZReportView.h"
#import "UIScrollView+EmptyDataSet.h"
#import "WHC_AutoLayout.h"

#define  FOOTVIEWHEIGHT  (TTextView_Height + kSafeAreaBottomHeight)

@interface QYCLA_XZConfessionDetailVC ()<HNZoneInputControllerDelegate,UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) UITableView *tableView;

@property (strong, nonatomic) UILabel *qyParm_footerLabel;
@property (strong, nonatomic) UIView *qyParm_footerView;

@property (strong, nonatomic) QYCLA_HNZoneInputController *inputController;

@property (strong, nonatomic) QYCLA_XZConfessionDetailHeaderView *qyParm_detailHeaderView;

@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *qyParm_commentsArray;

@end

@implementation QYCLA_XZConfessionDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
    
    [self eiliao_setUpNavigationBar];
    
    [self qyFunc_getData];
    
    [self Refresh];
    
    
    [self hn_footerView];
}

- (void)setupUI {
    
    self.gk_navTitle = @"表白详情";
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.tableView.backgroundColor = [UIColor clearColor];
    self.page = 1;
    
    [self.tableView registerClass:[QYCLA_XZCommentCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZCommentCell")];
    self.qyParm_associatedScollView = self.tableView;
    
}

- (void)eiliao_setUpNavigationBar {
    UIBarButtonItem *rigthItem = [[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:kHMD("icon_report")] style:(UIBarButtonItemStylePlain) target:self action:@selector(report)];

    self.gk_navRightBarButtonItem = rigthItem;
}


-(void)Refresh{
    kWeakObj(self);
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];

    }];
    
    self.tableView.mj_footer = [MJRefreshBackNormalFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self getListData];
    }];
    self.tableView.emptyDataSetSource = self;

}

- (void)qyFunc_getData {
    [self getDetailData];
    [self getListData];
}


- (void)getDetailData {
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/detail") pamameters:@{kHMD("love_wall_id") : self.qyParm_love_wall_id} qySucHandler:^(id  _Nonnull responseObject) {

        
        self.model = [QYCLA_ConfessionModel yy_modelWithDictionary:responseObject[@"d"]];




        self.qyParm_detailHeaderView.model = self.model;
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];

}



- (void)getListData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("love_wall_id")] = self.qyParm_love_wall_id;

    parameters[kHMD("pagesize")] = @"10";




    parameters[@"page"] = @(self.page);


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/replyList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dataDic = [responseObject valueForKey:@"d"];




        
        NSInteger pagetotal = 10;
        
        
        NSArray *array = [dataDic valueForKey:@"list"];



        
        if (self.page == 1) {
            self.tableView.mj_footer.hidden = NO;
            [self.qyParm_commentsArray removeAllObjects];
        }
        
        if (array.count < pagetotal) {
            self.tableView.mj_footer.hidden = YES;
        }
        
        
        for (NSDictionary *dic in array) {
            
            QYCLA_ConfessionCommentModel *qyParm_zoneModel = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:dic];
            
            QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
            
            [layout XZ_layoutWithCommentModel:qyParm_zoneModel];
            
            [self.qyParm_commentsArray addObject:layout];
            
        }
        if (self.qyParm_commentsArray.count == 0) {
            self.tableView.tableFooterView = nil;
            [self.qyParm_detailHeaderView viewWithTag:888123].hidden = true;
        }else{
            self.tableView.tableFooterView = self.qyParm_footerView;
            [self.qyParm_detailHeaderView viewWithTag:888123].hidden = false;
        }

        [self.tableView reloadData];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
        [self.tableView.mj_footer endRefreshing];
    } showLoading:NO];

}

- (void)report {
    
    MJWeakSelf;
    void (^act)(void) = ^void(void) {
        [weakSelf pushArlet];
    };
    NSArray *arr1 = @[@"政治敏感",@"色情低俗",@"广告骚扰",@"人身攻击",@"其他"];
    NSMutableArray *arr12 = [NSMutableArray array];
    [arr1 enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        [arr12 addObject:act];
    }];
    [QYCLA_YZEGlobalTool qyFunc_showSheet:arr1 blockArray:arr12 andTitle:@"请选择举报类型"];
}

- (void)pushArlet {
    
    MJWeakSelf;
    QYCLA_XZReportView *view = [[QYCLA_XZReportView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(343), kScaleWidth(282))];
    view.qyParm_sumbitAction = ^(NSString * _Nonnull repoTitle) {
        [weakSelf repotInfo:repoTitle];
    };
    
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = view;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeMaxWidth(kScaleWidth(343))
    .LeeClickBackgroundClose(YES)
    .LeeShow();
    
}

- (void)repotInfo:(NSString *)info {
    
    NSDictionary *qyParm_dict = @{
        @"love_wall_id" :  self.qyParm_love_wall_id,
        @"content" : info
    };
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/report") pamameters:qyParm_dict qySucHandler:^(id  _Nonnull responseObject) {

        
        [LEEAlert closeWithCompletionBlock:nil];
        [Toast showTipsViewWithString:@"举报提交成功"];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
    
}

- (void)hn_showEmptyStatusWithNetworkStatus:(BOOL)networkStatus {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeConfessionNull display:self.qyParm_commentsArray.count > 0 ? NO : YES qyParm_startY:kHeight * 0.45 networkStatus:networkStatus qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    
    return self.qyParm_commentsArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_XZCommentCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZCommentCell")];


    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    
    [cell qyFunc_setCellWithLayout:layout];
    cell.qyParm_new_avatarHandler = ^(QYCLA_XZConDetailCommentLayout * _Nonnull layout) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: layout.qyParm_commentModel.user_id];

    };
    return cell;
    
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    
    return layout.cellHeight;
    
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    
    QYCLA_XZConfessionComDetailVC *vc = [[QYCLA_XZConfessionComDetailVC alloc] init];
    vc.qyParm_love_wall_id = self.qyParm_love_wall_id;
    vc.qyParm_zLayout = layout;
    vc.qyParm_returnHandler = ^(QYCLA_XZConDetailCommentLayout * _Nonnull qyParm_zLayout) {
        [qyParm_zLayout XZ_layoutWithCommentModel:qyParm_zLayout.qyParm_commentModel];
        [self.qyParm_commentsArray replaceObjectAtIndex:indexPath.row withObject:qyParm_zLayout];
        [tableView reloadRow:indexPath.row inSection:indexPath.section withRowAnimation:(UITableViewRowAnimationAutomatic)];
    };
    [self.navigationController pushViewController:vc animated:YES];
    
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    QYCLA_ConfessionCommentModel *qyParm_replyModel = layout.qyParm_commentModel;
    
    if ([qyParm_replyModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        return YES;
    }
    
    
    return  NO;
    
}
- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZConDetailCommentLayout *layout = self.qyParm_commentsArray[indexPath.row];
    QYCLA_ConfessionCommentModel *qyParm_replyModel = layout.qyParm_commentModel;
    
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[kHMD("love_wall_reply_id")] = qyParm_replyModel.love_wall_reply_id;

        
        [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/deleteReply") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

            
            
            [tableView beginUpdates];
            
            [self.qyParm_commentsArray removeObject:layout];
            
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            
            [tableView endUpdates];
            
            
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        }];
        
    }];
    action1.backgroundColor = [UIColor redColor];
    
    return @[action1];
    
}



- (void)inputController:(QYCLA_HNZoneInputController *)inputController didChangeHeight:(CGFloat)height
{
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        
        
        CGRect inputFrame = ws.inputController.frame;
        inputFrame.size.height = height;
        inputFrame.origin.y =self.view.height - height;
        ws.inputController.frame = inputFrame;
    } completion:nil];
}

- (void)inputController:(QYCLA_HNZoneInputController *)inputController didSendMessage:(NSString *)msg
{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"content"] = msg;


    parameters[kHMD("love_wall_id")] = self.qyParm_love_wall_id;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/lovewall/addReply") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        [self.inputController reset];
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        QYCLA_ConfessionCommentModel *newCommentModel = [QYCLA_ConfessionCommentModel qyFunc_modelWithJson:data];
        
        QYCLA_XZConDetailCommentLayout *layout = [[QYCLA_XZConDetailCommentLayout alloc] init];
        
        [layout XZ_layoutWithCommentModel:
         newCommentModel];
        
        [self.qyParm_commentsArray insertObject:layout atIndex:0];
        
        [self.tableView reloadData];
        
        
        self.inputController.height = TTextView_Height;
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
}

- (UIView *)qyParm_footerView{
    if (!_qyParm_footerView) {
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth - kMargin16*2, kScaleWidth(12))];
        view.backgroundColor = [UIColor clearColor];
        UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("skill_pingjia_bottom"))];
    
        [view addSubview:img];
        img.whc_BottomSpace(0).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpace(-kScaleWidth(6));
        _qyParm_footerView = view;
    }
    return _qyParm_footerView;
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight - FOOTVIEWHEIGHT)];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.tableHeaderView = self.qyParm_detailHeaderView;
        _tableView.rowHeight = kScaleWidth(260);
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [self.view addSubview:_tableView];
        
        UITapGestureRecognizer *gestureRecognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tableViewClickEvent)];
        gestureRecognizer.numberOfTapsRequired = 1;
        gestureRecognizer.cancelsTouchesInView = NO;
        [_tableView addGestureRecognizer:gestureRecognizer];

    }
    return _tableView;
}

- (void)qyFunc_tableViewClickEvent {
    [_inputController reset];
}

- (QYCLA_XZConfessionDetailHeaderView *)qyParm_detailHeaderView {
    if (!_qyParm_detailHeaderView) {
        MJWeakSelf;
        _qyParm_detailHeaderView = [[QYCLA_XZConfessionDetailHeaderView alloc] initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(275 + 45))];
        _qyParm_detailHeaderView.qyParm_iconUserAction = ^(NSString * _Nonnull userId) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: userId];

          };
    }
    return _qyParm_detailHeaderView;
}

- (void)hn_footerView {
    
    _inputController = [[QYCLA_HNZoneInputController alloc] initWithFrame:CGRectMake(0, kHeight - FOOTVIEWHEIGHT, kWidth, FOOTVIEWHEIGHT)];
    _inputController.delegate = self;
    _inputController.textView.qyParm_inputTextView.qyParm_placeHolder = @"请输入评论内容";
    _inputController.backgroundColor = kUIColorFromHexAlpha(0x2C2C3A, 1);
    _inputController.textView.qyParm_inputTextView.qyParm_placeholderTextColor = kUIColorFromHexAlpha(0x9595A3, 1);
    _inputController.textView.qyParm_inputTextView.textColor = kWhiteColor;
    [self.view addSubview:_inputController];
}

- (NSMutableArray *)qyParm_commentsArray {
    if (!_qyParm_commentsArray) {
        _qyParm_commentsArray = [@[] mutableCopy];
    }
    return _qyParm_commentsArray;
}

- (UILabel *)qyParm_footerLabel {
    
    if (!_qyParm_footerLabel) {
        _qyParm_footerLabel = [[UILabel alloc] init];
        _qyParm_footerLabel.frame = CGRectMake(0, 0, self.view.width, kScaleWidth(40));
        _qyParm_footerLabel.textColor = kTitleColor999;
        _qyParm_footerLabel.font = kGlobelRegularFont(12);
        _qyParm_footerLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_footerLabel.text = @"已经显示完毕";
    }
    return _qyParm_footerLabel;
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    
    [self.qyParm_detailHeaderView.qyParm_countManger stop];
}

- (void)dealloc {
    
    kLog(@"销毁")
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"还没有人评论哦\n给TA写评论送上祝福吧";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return kScaleWidth(140);
}




@end
