
#import "QYCLA_PKRankListVC.h"
#import "QYCLA_GradientView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_YZESkillSharingEmptyCell.h"
#import "QYCLA_RoomRankModel.h"
#import "QYCLA_YZERefreshGifHeader.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_WQWRankSubVC.h"

@interface WQWPKRankSubListCell :UITableViewCell
@property(nonatomic, weak) UILabel *qyParm_rankLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;


@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UILabel *qyParm_userLab;

@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_roomImg;
@property(nonatomic, weak) UILabel *qyParm_roomLab;

@property(nonatomic, weak) UIImageView *qyParm_vipImg;
@property(nonatomic, weak) SDAnimatedImageView *qyParm_inpkImg;

- (void)setData:(WQWRoomPKRankModel *)model;

@property(nonatomic, copy) void (^qyParm_clickUser)(void);
@end

@implementation WQWPKRankSubListCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UILabel *qyParm_rankLab = [UILabel new];
    qyParm_rankLab.textColor = kTitleColor222;
    qyParm_rankLab.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(18)];


    qyParm_rankLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_rankLab = qyParm_rankLab;
    [self.contentView addSubview:qyParm_rankLab];

    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:qyParm_userImg];
    qyParm_userImg.layer.masksToBounds = true;
    qyParm_userImg.layer.cornerRadius = kScaleWidth(6);
    self.qyParm_roomImg = qyParm_userImg;

    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kTitleColor222;
    qyParm_nameLab.font = kGlobelRegularFont(14);
    self.qyParm_roomLab = qyParm_nameLab;
    [self.contentView addSubview:qyParm_nameLab];

    UILabel *nameLab2 = [UILabel new];
    nameLab2.textColor = [kTitleColor666 colorWithAlphaComponent:0.5];
    nameLab2.font = kGlobelMediumFont(14);
    self.qyParm_coinLab = nameLab2;
    [self.contentView addSubview:nameLab2];


    QYCLA_BUserImageView *qyParm_userImg2 = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg2.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:qyParm_userImg2];
    qyParm_userImg2.layer.masksToBounds = true;
    qyParm_userImg2.layer.cornerRadius = kScaleWidth(12);
    self.qyParm_userImg = qyParm_userImg2;

    UILabel *qyParm_nameLab2 = [UILabel new];
    qyParm_nameLab2.textColor = kRGBColor(0xffffff, 0.5);
    qyParm_nameLab2.font = kGlobelRegularFont(12);
    self.qyParm_userLab = qyParm_nameLab2;
    [self.contentView addSubview:qyParm_nameLab2];

    
    UIImageView *imgVip = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_pk_rank_mvp_icon"))];

    self.qyParm_vipImg = imgVip;
    [self.contentView addSubview:imgVip];

    SDAnimatedImageView *imgpk = [[SDAnimatedImageView alloc]initWithImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];
    imgpk.hidden = true;
    [self.contentView addSubview:imgpk];
    self.qyParm_inpkImg = imgpk;
    imgpk.whc_CenterYToView(0, qyParm_nameLab).whc_LeftSpaceToView(5, qyParm_nameLab).whc_Size(20, 20);

    qyParm_userImg.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(56));
    qyParm_rankLab.whc_LeftSpace(0).whc_CenterY(0).whc_RightSpaceToView(0, qyParm_userImg);
    
    nameLab2.whc_RightSpace(kScaleWidth(24)).whc_CenterY(0);
    
    qyParm_nameLab.whc_CenterYToView(0, qyParm_userImg).whc_LeftSpaceToView(kMargin16, qyParm_userImg).whc_WidthAuto().whc_Width(kScaleWidth(135)).whc_LessOrEqual();
    
    qyParm_userImg2.whc_BottomSpaceEqualView(qyParm_userImg).whc_LeftSpaceEqualView(qyParm_nameLab).whc_Size(kScaleWidth(24), kScaleWidth(24));
    qyParm_nameLab2.whc_LeftSpaceToView(8, qyParm_userImg2).whc_CenterYToView(0, qyParm_userImg2);
    
    imgVip.whc_LeftSpaceToView(2, qyParm_nameLab2).whc_CenterYToView(0, qyParm_nameLab2);
    
    UIButton *but = [UIButton new];
    [self.contentView addSubview:but];
    [but addTarget:self action:@selector(btnclickUser) forControlEvents:UIControlEventTouchUpInside];
    but.whc_LeftSpaceEqualView(qyParm_userImg2).whc_TopSpaceEqualView(qyParm_userImg2).whc_BottomSpaceEqualView(qyParm_userImg2).whc_RightSpaceEqualView(imgVip);
    
    
    qyParm_nameLab2.hidden = qyParm_userImg2.hidden = imgVip.hidden = but.hidden = true;

}

- (void)btnclickUser {
    self.qyParm_clickUser();
}

- (void)setData:(WQWRoomPKRankModel *)model{
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    [self.qyParm_roomImg qyFunc_setImageWithUrl:model.room_cover];
    self.qyParm_userLab.text = model.user_nickname;
    self.qyParm_roomLab.text = model.room_name;
    self.qyParm_coinLab.text = kstrForMat(model.score, @"");

    
    self.qyParm_inpkImg.hidden = ![model.in_pk_flg isEqualToString:@"Y"];

}

@end




@interface QYCLA_PKRankListVC ()<UITableViewDelegate,UITableViewDataSource,UIScrollViewDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataArr;

@property (nonatomic, strong) UIScrollView *tableHeadScrView;
@property (nonatomic, weak) UIPageControl *pageControl;
@property(nonatomic, assign) NSInteger page;


@property (nonatomic, strong) NSArray *qyParm_inpkDataArr;

@property (nonatomic, strong) NSMutableArray *qyParm_headViewArr;

@end

@implementation QYCLA_PKRankListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    
    self.page = 1;
    [self getData];
    
}
- (void)getData {
    
    [self getListData];
    
    NSString *url = kHMD("room/pk/getPkIngRoom");

    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:url pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *dic = [responseObject objectForKey:@"d"];



        NSArray *arr = [NSArray yy_modelArrayWithClass:[WQWRoomPKInRankModel class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];


        weakSelf.qyParm_rankRule_url = [dic objectForKey:kHMD("rule_url")];

    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)getListData {
    NSDictionary *dic = @{@"page":@(self.page),kHMD("pagesize"):@(qyParm_MCOListMaxcount)};


    NSString *url = kHMD("room/pk/getPkWeekRanking");

    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:url pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *dic = [responseObject objectForKey:@"d"];



        NSArray *arr = [NSArray yy_modelArrayWithClass:[WQWRoomPKRankModel class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];


        if (weakSelf.page == 1) {
            [weakSelf.dataArr removeAllObjects];
            weakSelf.tableView.mj_footer.hidden = false;
        }
        if (arr.count == 0 || arr.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        if (arr.count > 0) {
            [weakSelf.dataArr addObjectsFromArray:arr];
        }
        
        if (weakSelf.page == 1) {
            for (int i = 0; i < MIN(3, weakSelf.dataArr.count); i++) {
                WQWRankSubHeadView *view = weakSelf.qyParm_headViewArr[i];
                [view setData3:weakSelf.dataArr[i]];
            }
            for (int i = 0; i<3; i++) {
                if (weakSelf.dataArr.count > 0) {
                    [weakSelf.dataArr removeFirstObject];
                }
            }
        }

        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
    } showLoading:false];
}

- (void)setupUI {

     
    
    
    

    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("live_rank_bgtop")];

    [self.view addSubview:img];
    img.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(350));

    
    UIImageView *img2 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(12, 12, 0, 0);
        corner.fillColor = kWhiteColor;
    } size:CGSizeMake(kWidth, kScaleWidth(18))]];
    [self.view addSubview:img2];
    img2.whc_TopSpace(kScaleWidth(245)+kNavigationBarHeight).whc_CenterX(0);

    
    UIView *qyParm_headView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(250))];
    [self.view addSubview:qyParm_headView];
    qyParm_headView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kNavigationBarHeight).whc_Height(kScaleWidth(245));

    CGFloat w = ceil( kScaleWidth(347) / 3);
    CGFloat h = kScaleWidth(230);
    WQWRankSubHeadView *view1 = [WQWRankSubHeadView new];
    WQWRankSubHeadView *view2 = [WQWRankSubHeadView new];
    WQWRankSubHeadView *view3 = [WQWRankSubHeadView new];
    [qyParm_headView addSubview:view1];
    [qyParm_headView addSubview:view2];
    [qyParm_headView addSubview:view3];
    self.qyParm_headViewArr = [@[view1,view2,view3]mutableCopy];
    for (NSInteger i = 0; i<self.qyParm_headViewArr.count; i++) {
        WQWRankSubHeadView *view = self.qyParm_headViewArr[i];
        view.tag = i;
        view.userInteractionEnabled = true;
        [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [self jumpVC:view.model];
        }]];
    }

    view1.whc_CenterX(0).whc_TopSpace(kScaleWidth(15)).whc_Size(w, h);
    view2.whc_CenterX(-w).whc_TopSpace(kScaleWidth(40)).whc_Size(w, h);
    view3.whc_CenterX(w).whc_TopSpace(kScaleWidth(40)).whc_Size(w, h);


    [self.view addSubview:self.tableView];
    self.tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(-5, img2);

    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getData];
    }];;

    self.tableView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];

}

- (void)jumpVC:(QYCLA_RoomRankModel *)model{
    if (model.room_id.isNotBlank) {
        [self pushRoom:model.room_id];
    }
}
- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    NSInteger curSection = round(scrollView.contentOffset.x / scrollView.frame.size.width);
    _pageControl.currentPage = curSection;

}


- (void)reloadHeadView {
    [self.tableHeadScrView removeAllSubviews];
    MJWeakSelf
    if (self.qyParm_inpkDataArr.count > 0) {
        CGFloat left = 0;
        for (WQWRoomPKInRankModel *model in self.qyParm_inpkDataArr) {
            UIImageView *bgimg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("rank_pk_list_bg"))];

            [self.tableHeadScrView addSubview:bgimg];
            bgimg.whc_LeftSpace(left).whc_TopSpace(0).whc_Size(kScaleWidth(343), kScaleWidth(95));
            
            UIImageView *img1 = [UIImageView new];
            [self.tableHeadScrView addSubview:img1];
            
            UIImageView *img12 = [UIImageView new];
            [self.tableHeadScrView addSubview:img12];

            UILabel *lab1 = [UILabel new];
            lab1.textColor = [UIColor whiteColor];;
            lab1.font = kGlobelRegularFont(12);
            lab1.textAlignment = NSTextAlignmentCenter;
            [self.tableHeadScrView addSubview:lab1];
            UILabel *lab12 = [UILabel new];
            lab12.textColor = [UIColor whiteColor];;
            lab12.font = kGlobelRegularFont(12);
            lab12.textAlignment = NSTextAlignmentCenter;
            [self.tableHeadScrView addSubview:lab12];

            [img1 qyFunc_setImageWithUrl:model.room_cover];
            [img12 qyFunc_setImageWithUrl:model.accept_room_cover];
            [lab1 setText:model.room_name];
            [lab12 setText:model.accept_room_name];
            
            img1.whc_LeftSpaceEqualViewOffset(bgimg, kScaleWidth(38)).whc_TopSpaceEqualViewOffset(bgimg, kMargin15).whc_Size(kScaleWidth(48), kScaleWidth(48));
            img12.whc_RightSpaceEqualViewOffset(bgimg, kScaleWidth(38)).whc_TopSpaceEqualView(img1).whc_SizeEqualView(img1);
            
            lab1.whc_TopSpaceToView(4, img1).whc_CenterXToView(0, img1).whc_Width(kScaleWidth(115));
            lab12.whc_TopSpaceEqualView(lab1).whc_CenterXToView(0, img12).whc_Width(kScaleWidth(115));
            kCornerViewBorderRadius(img1, 6, 1, [UIColor whiteColor]);
            kCornerViewBorderRadius(img12, 6, 1, [UIColor whiteColor]);
            
            UIButton *qyParm_leftBtn = [UIButton new];
            [self.tableHeadScrView addSubview:qyParm_leftBtn];
            UIButton *leftBt2n = [UIButton new];
            [self.tableHeadScrView addSubview:leftBt2n];

            qyParm_leftBtn.whc_LeftSpaceEqualView(bgimg).whc_HeightEqualView(bgimg).whc_Width(kScaleWidth(343/2));
            leftBt2n.whc_LeftSpaceToView(0, qyParm_leftBtn).whc_CenterYToView(0, qyParm_leftBtn).whc_SizeEqualView(qyParm_leftBtn);
            
            [qyParm_leftBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
                [weakSelf pushRoom:model.room_id];
            }];
            [leftBt2n addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
                [weakSelf pushRoom:model.accept_room_id];
            }];

            left += kScaleWidth(343);
        }
    }else{
        UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("rank_pk_list_bg"))];

        [self.tableHeadScrView addSubview:img2];
        img2.whc_LeftSpace(0).whc_TopSpace(0).whc_Size(kScaleWidth(343), kScaleWidth(95));
        UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_pk_rank_in_empty"))];

        UIImageView *img1 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("room_pk_rank_in_empty"))];

        [self.tableHeadScrView addSubview:img];
        img.whc_LeftSpace(kScaleWidth(32)).whc_CenterY(0);
        [self.tableHeadScrView addSubview:img1];
        img1.whc_LeftSpace(kScaleWidth(256)).whc_CenterY(0);;
    }
    
    self.tableHeadScrView.contentSize = CGSizeMake(kScaleWidth(343) *MAX(self.qyParm_inpkDataArr.count, 1), kScaleWidth(95));
    
    self.pageControl.numberOfPages = MAX(self.qyParm_inpkDataArr.count, 1);
    self.pageControl.hidden = !(self.qyParm_inpkDataArr.count > 1);
}



- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.dataArr.count == 0) {
        NSString *text = @"还没有人上榜哦~";
        QYCLA_YZESkillSharingEmptyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];


        [cell.qyParm_emptyLab setText:text];
        cell.backgroundColor = [UIColor clearColor];
        return cell;
    }

    WQWPKRankSubListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WQWPKRankSubListCell")];


    cell.backgroundColor = [UIColor clearColor];
    [cell.qyParm_rankLab setText:@(indexPath.row+4).stringValue];
    WQWRoomPKRankModel *model = self.dataArr[indexPath.row];
    [cell setData:model];
    [cell setQyParm_clickUser:^{
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];

    }];
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count?:1;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    WQWRoomPKRankModel *model = self.dataArr[indexPath.row];
    [self pushRoom:model.room_id];
}

- (void)pushRoom:(NSString *)room_id {
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:self inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



    }];

}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (self.dataArr.count == 0) {
        return 200;
    }
    return kScaleWidth(71);
}



- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] init];
        tableView.delegate = self;
        tableView.dataSource = self;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.showsVerticalScrollIndicator = false;
        [tableView registerClass:[WQWPKRankSubListCell class] forCellReuseIdentifier:kHMD("WQWPKRankSubListCell")];

        [tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];



        _tableView = tableView;
    }
    return _tableView;
}

- (NSMutableArray *)dataArr {
    if (!_dataArr) {
        _dataArr = @[].mutableCopy;
    }
    return _dataArr;
}
- (NSArray *)qyParm_inpkDataArr {
    if (!_qyParm_inpkDataArr) {
        _qyParm_inpkDataArr = @[];
    }
    return _qyParm_inpkDataArr;
}


- (UIView *)listView{
    return self.view;
}




@end
