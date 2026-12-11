
#import "QYCLA_WQWAllNoticeListVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWAllNoticeCell.h"
#import "SWEETGiftHeadLineModel.h"
#import "QYCLA_VoiceRoomTool.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_WQWAllNoticeListVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;
@property(nonatomic, copy) NSString *last_log_id;

@property(nonatomic, assign) BOOL showTop;

@property(nonatomic, strong) SWEETAllNoticeModel *topModel;
@property(nonatomic, strong) QYCLA_WQWAllNoticeTopView *topView;
@end

@implementation QYCLA_WQWAllNoticeListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    
    [self qyFunc_setupUI];
    [self qyFunc_getData];

    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_publicAllNotice:) name:kHMD("qyParm_all_platform_broadcast") object:nil];


}

- (void)qyFunc_publicAllNotice:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    SWEETAllNoticeModel *model = [SWEETAllNoticeModel yy_modelWithDictionary:data];
    
    if (self.showTop) {
        [self insertCellFnc];
    }
    self.topModel = model;

    
    if (self.topModel.broadcast_id.isNotBlank) {
        NSInteger index = -1;
        for (NSInteger inde1 = 0; inde1 < self.dataSourceArray.count; inde1++) {
            SWEETAllNoticeModel *model = self.dataSourceArray[inde1];
            if ([self.topModel.broadcast_id isEqualToString:model.broadcast_id]) {
                index = inde1;
                break;
            }
        }
        if (index != -1) {
            [self.tableView beginUpdates];
            [self.dataSourceArray removeObjectAtIndex:index];
            [self.tableView deleteRow:index inSection:0 withRowAnimation:UITableViewRowAnimationFade];
            [self.tableView endUpdates];

        }
    }

    
    self.showTop = true;
    [self reloadTop];
    [self qyFunc_beginHideNotice:model.remove_time.integerValue];

}

- (void)qyFunc_beginHideNotice:(NSInteger)remove_time {
    [NSObject cancelPreviousPerformRequestsWithTarget:self];
    NSInteger qyParm_timeStr = [[NSDate date] timeIntervalSince1970];
    if (remove_time > qyParm_timeStr) {
        [self performSelector:@selector(hiddenTopNotice) withObject:nil afterDelay:remove_time-qyParm_timeStr];
    }
}

- (void)insertCellFnc {
    if (self.topModel == nil) {
        return;
    }
    [self.tableView beginUpdates];

    [self.dataSourceArray insertObject:self.topModel atIndex:0];
    [self.tableView insertRowsAtIndexPaths:@[[NSIndexPath indexPathForRow:0 inSection:0]] withRowAnimation:UITableViewRowAnimationFade];
    [self.tableView endUpdates];
}

- (void)hiddenTopNotice {
    if (self.showTop) {
        [self insertCellFnc];
        self.showTop = false;
        [self reloadTop];
    }
}

- (void)reloadTop {
    if (self.showTop) {
        [self.topView qyFunc_setDataModel:self.topModel];
    }else{
        [self.topView qyFunc_setNull];
    }
}

- (void)qyFunc_getData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getCurrentShowBroadcast") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];

        
        
        SWEETAllNoticeModel *model = [SWEETAllNoticeModel yy_modelWithDictionary:[d valueForKey:kHMD("row")]];

        if (model.broadcast_id.isNotBlank) {
            weakSelf.showTop = true;
            [weakSelf qyFunc_beginHideNotice:model.remove_time.integerValue];
        }else{
            weakSelf.showTop = false;
        }
        weakSelf.topModel = model;
        [weakSelf reloadTop];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf qyFunc_getListData];
    } showLoading:NO];
}

- (void)qyFunc_getListData {
    self.tableView.mj_footer.hidden = false;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("last_log_id")] = self.last_log_id;


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/allPlatformBroadcastList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        NSDictionary *d = [responseObject valueForKey:@"d"];



        NSArray *list = [NSArray yy_modelArrayWithClass:[SWEETAllNoticeModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];


        if (list.count == 0) {
            weakSelf.tableView.mj_footer.hidden = true;
            return;
        }
        if (list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        if ([weakSelf.last_log_id isEqualToString:@""]) {

            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:list];
        
        if (weakSelf.showTop && weakSelf.topModel.broadcast_id.isNotBlank) {
                NSInteger index = -1;
                for (NSInteger inde1 = 0; inde1 < weakSelf.dataSourceArray.count; inde1++) {
                    SWEETAllNoticeModel *model = weakSelf.dataSourceArray[inde1];
                    if ([weakSelf.topModel.broadcast_id isEqualToString:model.broadcast_id]) {
                        index = inde1;
                        break;
                    }
                }
                if (index != -1) {
                    [weakSelf.dataSourceArray removeObjectAtIndex:index];
                }
        }
        [weakSelf.tableView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
    } showLoading:NO];
}


- (void)qyFunc_setupUI {
    UITableView *tab = [UITableView new];
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    tab.backgroundColor = [UIColor clearColor];
    tab.delegate = self;
    tab.dataSource = self;
    tab.showsVerticalScrollIndicator = false;
    tab.emptyDataSetSource = self;
    [self.view addSubview:tab];
    self.tableView = tab;
    
    QYCLA_WQWAllNoticeTopView *view = [QYCLA_WQWAllNoticeTopView new];
    self.topView = view;
    [self.view addSubview:view];
    view.whc_TopSpace(5).whc_CenterX(0).whc_Size(kWidth, kScaleWidth(155));

    [view qyFunc_setNull];
    tab.whc_TopSpaceToView(0, view).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

    view.userInteractionEnabled = true;
    MJWeakSelf
    [view addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf pushRoom:view.room_id :view.user_id];
    }]];
    
    self.last_log_id = @"";

    
    tab.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.last_log_id = @"";

        [weakSelf qyFunc_getData];
    }];
    tab.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        if (weakSelf.dataSourceArray.count > 0) {
            SWEETAllNoticeModel *model = weakSelf.dataSourceArray.lastObject;
            weakSelf.last_log_id = model.broadcast_id;
        }
        [weakSelf qyFunc_getListData];
    }];
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"QYCLA_WQWAllNoticeCell";
    QYCLA_WQWAllNoticeCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_WQWAllNoticeCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
        [cell qyFunc_setDataModel:self.dataSourceArray[indexPath.row]];

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    SWEETAllNoticeModel *model = self.dataSourceArray[indexPath.row];
    [self pushRoom:model.room_id :model.user_id];
}
- (void)pushRoom:(NSString *)room_id :(NSString *)user_id {
    if (room_id.isNotBlank && ![room_id isEqualToString:@"0"]) {

        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"-1" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

        }];
    }else{
        if (user_id.isNotBlank) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: user_id];
        }
    }

}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(92);
}


- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有人发广播";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListImage;

}

- (UIView *)listView{
    return self.view;
}


- (void)dealloc
{
    [NSThread cancelPreviousPerformRequestsWithTarget:self];
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
