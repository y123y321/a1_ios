
#import "QYCLA_MessageFollowVC.h"
#import "QYCLA_VoiceRoomTool.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_HomeFollowModel.h"
#import "QYCLA_WQWMainPartyCell.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_VoiceRoomTool.h"


@interface WMsgFollowModel : NSObject
@property (nonatomic , copy) NSString              * user_category;
@property (nonatomic , copy) NSString              * user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * user_enter_room_id;
@end
@implementation WMsgFollowModel
@end

@interface WMsgFollowHeadCell : UICollectionViewCell

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *roomNameLab;
@property(nonatomic, weak) UILabel *qyParm_userNameLab;

@end


@implementation WMsgFollowHeadCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {

    

    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    self.roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    
    UILabel *qyParm_categoryLab = [UILabel new];
    qyParm_categoryLab.textColor = kTitleColor222;
    qyParm_categoryLab.font = kGlobelMediumFont(12);
    qyParm_categoryLab.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:qyParm_categoryLab];
    self.roomNameLab = qyParm_categoryLab;



    UILabel *lab1 = [UILabel new];
    lab1.textColor = kTitleColor999;
    lab1.font = kGlobelMediumFont(10);
    lab1.textAlignment = NSTextAlignmentCenter;
    self.qyParm_userNameLab = lab1;
    [self.contentView addSubview:lab1];

    
    coverImg.whc_Size(kScaleWidth(52), kScaleWidth(52)).whc_TopSpace(kScaleWidth(20)).whc_CenterX(0);
    
    
    qyParm_categoryLab.whc_TopSpaceToView(kScaleWidth(8), coverImg).whc_LeftSpace(5).whc_RightSpace(5);
    lab1.whc_TopSpaceToView(kScaleWidth(3), qyParm_categoryLab).whc_LeftSpace(5).whc_RightSpace(5);

    [self.roomCoverImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(26)];

}

@end

@interface WQWMsgFollowHeadView:UIView<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource>
@property (strong, nonatomic) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *qyParm_listDataArray;

@property(nonatomic, assign) BOOL qyParm_inReload;
@property(nonatomic, copy) void (^reloadNextPage)(NSInteger);
@property(nonatomic, assign) NSInteger page;
- (void)refreshData:(NSArray *)array;
@end
@implementation WQWMsgFollowHeadView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        self.frame = CGRectMake(0, 0, kWidth,kScaleWidth(200));

    }
    return self;
}

- (NSMutableArray *)qyParm_listDataArray{
    if (!_qyParm_listDataArray) {
        _qyParm_listDataArray = @[].mutableCopy;
    }
    return _qyParm_listDataArray;
}

- (void)setupUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(80), kScaleWidth(138));
    layout.minimumInteritemSpacing = kMargin16;
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.emptyDataSetSource = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[WMsgFollowHeadCell class] forCellWithReuseIdentifier:kHMD("WMsgFollowHeadCell")];

    collectionView.backgroundColor = kWhiteColor;

    self.collectionView = collectionView;

    UILabel *lab = [UILabel new];
    lab.tag = 888;
    lab.text = @"我的关注";
    lab.textColor = kTitleColor999;
    lab.font = kGlobelMediumFont(14);
    
    [self addSubview:lab];
    [self addSubview:collectionView];

    lab.whc_TopSpace(kScaleWidth(2)).whc_Height(kScaleWidth(45)).whc_LeftSpace(kMargin16).whc_RightSpace(0);
    collectionView.whc_LeftSpace(kMargin16).whc_TopSpaceToView(8, lab).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(140));

    kCornerViewBorderRadius(collectionView, kScaleWidth(6), 0, [UIColor clearColor]);
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 1;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.qyParm_listDataArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    WMsgFollowHeadCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WMsgFollowHeadCell") forIndexPath:indexPath];

    WMsgFollowModel *model = self.qyParm_listDataArray[indexPath.row];
    [cell.roomCoverImg qyFunc_setImageWithUrl:model.user_avatar];
    cell.roomNameLab.text = model.user_nickname;
    
    if ([model.user_category isEqualToString:kHMD("live")]) {

        cell.qyParm_userNameLab.text = @"直播中";
    }else if ([model.user_category isEqualToString:kHMD("party")]) {

        cell.qyParm_userNameLab.text = @"派对中";
    }else{
        cell.qyParm_userNameLab.text = @"在线";
    }
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    NSString *room_id = @"";



    WMsgFollowModel *model = self.qyParm_listDataArray[indexPath.row];
    
    if ([model.user_category isEqualToString:kHMD("user")]) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];


    }else{
        room_id = model.user_enter_room_id;
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        }];
    }
    
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:@"没有添加过关注哦~"];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    UIImage *qyParm_img = kIMAGEMake(kHMD("live_main_list_null"));

    return qyParm_img;
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -10;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    if (scrollView.contentOffset.x + kWidth  > scrollView.contentSize.width - 100 ) {
        if (self.reloadNextPage) {
            self.reloadNextPage(self.page);
        }
    }
}


- (void)refreshData:(NSArray *)array{
    if (self.page == 1) {
        [self.qyParm_listDataArray removeAllObjects];
    }
    [self.qyParm_listDataArray addObjectsFromArray:array];

    
    if (self.qyParm_listDataArray.count > 0){
        [self viewWithTag:888].hidden = false;
        self.collectionView.backgroundColor = kLineColor;
    }else{
        self.collectionView.backgroundColor = kWhiteColor;
        [self viewWithTag:888].hidden = true;
    }
    [self.collectionView reloadData];
    self.page += 1;
}



@end

@interface QYCLA_MessageFollowVC ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, weak) WQWMsgFollowHeadView *qyParm_headView;

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *likeArray1;
@property (nonatomic, strong) NSMutableArray *likeArray2;


@property(nonatomic, assign) BOOL qyParm_endNext;
@end

@implementation QYCLA_MessageFollowVC


- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("first_page_interest");

}

- (UIView *)listView{
    return self.view;
}



- (void)getFollowData {
    self.qyParm_endNext = false;
    [self getFollowData2];
    self.qyParm_headView.page = 1;
    [self getPageFollowData:1];
}

- (void)getPageFollowData:(NSInteger)page {
    if (self.qyParm_endNext) {
        return;
    }
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/getMyFollowOnlineUser") pamameters:@{@"page":@(page),kHMD("pagesize"):@(qyParm_MCOListMaxcount)} qySucHandler:^(id  _Nonnull responseObject) {


        NSArray *arr = [NSArray yy_modelArrayWithClass:[WMsgFollowModel class] json:[responseObject[@"d"][@"list"] yy_modelToJSONString]];



        if (arr.count < qyParm_MCOListMaxcount) {
            weakSelf.qyParm_endNext = true;
        }
        [weakSelf.qyParm_headView refreshData:arr];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:false];
}


- (void)getFollowData2 {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("user/user/follow") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        QYCLA_HomeFollowModel *model = [QYCLA_HomeFollowModel qyFunc_modelWithJson:[responseObject objectForKey:@"d"]];



        [weakSelf.likeArray1 removeAllObjects];
        [weakSelf.likeArray1 addObjectsFromArray:model.follow_room];
        [weakSelf.likeArray2 removeAllObjects];
        [weakSelf.likeArray2 addObjectsFromArray:model.guess_you_like];
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
    } showLoading:false];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    QYCLA_HomeCategoryModel *model ;
    if (indexPath.section == 0) {
        model = self.likeArray1[indexPath.row];
    }else{
        model = self.likeArray2[indexPath.row];
    }
    
    QYCLA_WQWMainPartyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];


    [cell setDataModel:model];
    return cell;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (section == 0) {
        return self.likeArray1.count;
    }
    return self.likeArray2.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSString *roomid = @"";



    if (indexPath.section == 0) {
        WQWHomeFollowRoomModel *model = self.likeArray1[indexPath.row];
        roomid = model.room_id;
    }else{
        WQWHomeFollowRoomModel *model = self.likeArray2[indexPath.row];
        roomid = model.room_id;
    }
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomTable];
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:roomid room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




    }];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(115);
}


- (void)setupUI {
    UITableView *tableView = [[UITableView alloc] init];
    tableView.delegate = self;
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.showsVerticalScrollIndicator = false;
    [tableView registerClass:[QYCLA_WQWMainPartyCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_WQWMainPartyCell")];

    [tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("headView")];


    WQWMsgFollowHeadView *head = [WQWMsgFollowHeadView new];
    MJWeakSelf;
    head.reloadNextPage = ^(NSInteger page) {
        [weakSelf getPageFollowData:page];
    };
    tableView.tableHeaderView = head;
    self.qyParm_headView = head;

    self.tableView = tableView;
    [self.view addSubview:tableView];
    [tableView whc_AutoSize:0 top:0 right:0 bottom:0];
    [self getFollowData];

    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf getFollowData];
    }];

}


- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("headView")];

    view.backgroundColor = kWhiteColor;
    view.contentView.backgroundColor = kWhiteColor;
    if ([view viewWithTag:99]==nil) {
        UILabel *label = [[UILabel alloc] init];
        label.font = kGlobelMediumFont(14);
        label.textColor = kTitleColor999;
        label.tag = 99;
        [view.contentView addSubview:label];
        label.whc_LeftSpace(kMargin15).whc_RightSpace(kMargin15).whc_CenterY(10);
    }
    UILabel *lab = (UILabel *)[view viewWithTag:99];
    lab.text = section == 0?@"派对中":@"热聊中";
    return view;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    if (section == 0) {
        return self.likeArray1.count == 0 ?0:50;
    }
    return self.likeArray2.count == 0 ?0:50;
}

- (NSMutableArray *)likeArray1{
    if (!_likeArray1) {
        _likeArray1 = @[].mutableCopy;
    }
    return _likeArray1;
}

- (NSMutableArray *)likeArray2{
    if (!_likeArray2) {
        _likeArray2 = @[].mutableCopy;
    }
    return _likeArray2;
}


@end
