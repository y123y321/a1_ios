
#import "QYCLA_XZHeatRankView.h"
#import "QYCLA_XZHeatHeaderView.h"
#import "QYCLA_XZHeatDefaultCell.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_PublicLabel.h"

@interface QYCLA_XZHeatRankView ()<UITableViewDataSource,UITableViewDelegate,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (strong, nonatomic) UITableView *tableView;

@property (strong, nonatomic) QYCLA_XZHeatHeaderView *qyParm_headerView;

@property (strong, nonatomic) QYCLA_HeatRankModel *model;
@property (assign, nonatomic) NSInteger index;


@end

@implementation QYCLA_XZHeatRankView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.index = 0;
    
    self.backgroundColor = [UIColor whiteColor];
    
    [self.tableView registerClass:[QYCLA_XZHeatDefaultCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZHeatDefaultCell")];


    
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [self initData];
    }];
}

- (void)setRoomId:(NSString *)roomId {
    _roomId = roomId;
    [self initData];
}

- (void)initData2 {

    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("room/live/liveRoomHotRanking") pamameters:@{@"page":@(1),kHMD("pagesize"):@"100",kHMD("range"):self.index == 0?kHMD("half_hour"):kHMD("last_half_hour"),@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


        weakSelf.model = [QYCLA_HeatRankModel yy_modelWithDictionary:responseObject[@"d"]];

        NSString *rank_index = weakSelf.index == 0 ? weakSelf.model.room_rank : weakSelf.model.room_rank;
        
        weakSelf.qyParm_headerView.qyParm_pmLabel.text = kstrForMat(@"当前房间排名：", rank_index.isNotBlank ? rank_index : @"--");
        weakSelf.qyParm_headerView.qyParm_pmLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_headerView.qyParm_pmLabel.text substring:rank_index.isNotBlank ? rank_index : @"--" color:kColor(0xFFB440)];

        
        weakSelf.model.index = weakSelf.index;
        [weakSelf.qyParm_headerView setModel2:weakSelf.model];
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:true];
}

- (void)initData {
    
    if (self.isLive) {
        [self initData2];
        return;
    }
    NSString *qyParm_urlString = self.index == 0 ? kHMD("live/rank/roomHot") : kHMD("live/rank/lastHourRoomHotRank");


    MJWeakSelf;
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_urlString pamameters:@{@"room_id" : self.roomId} qySucHandler:^(id  _Nonnull responseObject) {



        weakSelf.model = [QYCLA_HeatRankModel yy_modelWithDictionary:responseObject[@"d"]];




        
        NSString *rank_index = self.index == 0 ? weakSelf.model.room_info.rank_index : weakSelf.model.room_info.rank_index;
        weakSelf.qyParm_headerView.qyParm_pmLabel.text = kstrForMat(@"当前房间排名：", rank_index.isNotBlank ? rank_index : @"--");
        weakSelf.qyParm_headerView.qyParm_pmLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:weakSelf.qyParm_headerView.qyParm_pmLabel.text substring:rank_index.isNotBlank ? rank_index : @"--" color:kColor(0xFFB440)];




        weakSelf.model.index = weakSelf.index;
        [weakSelf.qyParm_headerView setModel:weakSelf.model];
        [weakSelf.tableView reloadData];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:true];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_XZHeatDefaultCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZHeatDefaultCell")];

    cell.isLive = self.isLive;
    cell.index = indexPath.row + 2;
    cell.roomId = self.roomId;
    if (self.index == 0) {
        cell.model = self.model.list[indexPath.row + 1];
    } else {
        cell.qyParm_hourModel = self.model.list[indexPath.row + 1];
    }
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.model.list.count - 1;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(100);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    [self qyFunc_dismissAnimated:true completion:nil];
    XZHeatRoomInfo *model = self.model.list[indexPath.row + 1];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

    }];
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.dataSource = self;
        tableView.delegate = self;
        tableView.emptyDataSetSource = self;
        tableView.emptyDataSetDelegate = self;
        
        _tableView = tableView;
        [self addSubview:self.tableView];
        
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.qyParm_headerView.mas_bottom);
            make.left.right.equalTo(self);
            make.height.offset(kScaleWidth(310));
        }];
    }
    return _tableView;
}

- (QYCLA_XZHeatHeaderView *)qyParm_headerView {
    if (!_qyParm_headerView) {
        MJWeakSelf;
        _qyParm_headerView = [QYCLA_XZHeatHeaderView lgf];
        [self addSubview:_qyParm_headerView];
        _qyParm_headerView.qyParm_timeSeleted = ^(NSInteger index) {
            weakSelf.index = index;
            [weakSelf initData];
        };
        _qyParm_headerView.qyParm_disAction = ^{
            [weakSelf qyFunc_dismissAnimated:true completion:nil];
        };
        
        _qyParm_headerView.scrollSelf = ^{
            __block NSInteger index = -1;
            [weakSelf.model.list enumerateObjectsUsingBlock:^(XZHeatRoomInfo * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                if ([obj.room_id isEqualToString:weakSelf.roomId ]) {
                    index = idx - 1;
                    *stop = true;
                    return;
                }
            }];
            if (index >= 0) {
                [weakSelf.tableView scrollToRow:index inSection:0 atScrollPosition:(UITableViewScrollPositionMiddle) animated:true];
            }
        };
        
        [_qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self);
            make.height.offset(kScaleWidth(200));
        }];
        
    }
    return _qyParm_headerView;
}

- (CGFloat)cornerRadius {
    return 10;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(510) + kSafeAreaBottomHeight);
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)qyParm_anchorModalToLongForm {
    return NO;
}


- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂无排行";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *qyParm_attributedString = [[NSMutableDictionary alloc]init];
    [qyParm_attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:qyParm_attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -64.f;
}

- (void)panModalWillDismiss {
    [self.qyParm_headerView.qyParm_menuView dismiss];
}

- (BOOL)showDragIndicator{
    return false;
}



@end
