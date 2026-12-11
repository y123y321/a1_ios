
#import "QYCLA_LiveFansRankView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamRankCell.h"
#import "QYCLA_FansVM.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_FansteamModel.h"
#import "QYCLA_FansteamPeopleView.h"
#import "QYCLA_FansTeamLevelView.h"

@interface QYCLA_LiveFansRankView ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate,DZNEmptyDataSetSource>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_detaileLabel;
@property (nonatomic, weak) UIButton *qyParm_hideButton;

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UIView *footView;


@property(nonatomic, assign) NSInteger page;

@property(nonatomic, strong) WQWFansteamRankModel *rankModel;
@end


@implementation QYCLA_LiveFansRankView

- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.2);
    }];
    
}

- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}

- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(455) ;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kRGBColor(0x020420, 1.0);
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kWhiteColor;
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.text = @"粉丝排行榜";
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;


    UIButton *hideBtn = [UIButton newBtnByPram:kTitleColor999 font:kGlobelRegularFont(14) title:@"  隐身"];
    [hideBtn setImage:kIMAGEMake(kHMD("fansteam_hide")) forState:UIControlStateNormal];

    [hideBtn setImage:kIMAGEMake(kHMD("fansteam_inhide")) forState:UIControlStateSelected];

    [containerView addSubview:hideBtn];
    [hideBtn addTarget:self action:@selector(setRankHidden:) forControlEvents:UIControlEventTouchUpInside];
    self.qyParm_hideButton = hideBtn;
    
    UIImage *img = [QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")];
    img = [img imageChangeColor:kWhiteColor];
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:img forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.emptyDataSetSource = self;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    [tableView registerClass:[QYCLA_FansteamRankCell class] forCellReuseIdentifier:kHMD("TTXQCLSA_FansteamRankCell")];

    MJWeakSelf
    tableView.mj_footer = [MJRefreshAutoNormalFooter footerWithRefreshingBlock:^{
        weakSelf.page ++;
        [weakSelf reloadData];
    }];
    tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf reloadData];
    }];
    [containerView addSubview:tableView];
    self.tableView = tableView;
        
    
    
    UIView *ffotVie = [UIView new];
    self.footView = ffotVie;
    ffotVie.hidden = true;
    [containerView addSubview:ffotVie];

    ffotVie.layer.shadowColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:0.2].CGColor;
    ffotVie.layer.shadowOffset = CGSizeMake(0,-1);
    ffotVie.layer.shadowOpacity = 1;
    ffotVie.layer.shadowRadius = 0;
    
    
    CGFloat titleLabelY = kScaleWidth(13);
    self.titleLabel.whc_CenterX(0).whc_TopSpace(titleLabelY);
    
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonY = kScaleWidth(6);
    qyParm_closeButton.whc_RightSpace(closeButtonY).whc_TopSpace(closeButtonY).whc_Size(closeButtonW, closeButtonW);
    hideBtn.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    
    self.tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(titleLabelY, self.titleLabel).whc_BottomSpace(0);
    
    ffotVie.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(72));
}

- (void)setBaseModel:(WQWFansteamInfoModel *)baseModel{
    _baseModel = baseModel;
    self.page = 1;
    if (![self.baseModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
        self.footView.hidden = false;
        self.tableView.whc_BottomSpace( kScaleWidth(72));

        QYCLA_FansteamPeopleView *view = [QYCLA_FansteamPeopleView new];
        view.backgroundColor = self.containerView.backgroundColor;
        view.levelView.groupName = self.baseModel.group_name;
        [view viewsetMyDataModel:nil];
        [view setClickRight:^{
            [self qyFunc_hideView];
        }];
        [self.footView addSubview:view];
        [view whc_AutoSize:0 top:0 right:0 bottom:0];
    }
    
    [self reloadData];
}

- (void)reloadData {
    if (!self.baseModel.user_id.isNotBlank) {
        [self qyFunc_hideView];
        return;
    }
    NSDictionary *parm = @{kHMD("to_user_id"):self.baseModel.user_id,

                           @"category":@"all",
                           @"page":@(self.page),
                           @"pagesize":@(qyParm_MCOListMaxcount)};
    MJWeakSelf
    [QYCLA_FansVM getFansRankListPage:parm qySucHandler:^(id  _Nonnull result) {
        NSDictionary *d = [result valueForKey:@"d"];


        NSArray *list = [NSArray yy_modelArrayWithClass:[WQWFansListModel class] json:[[d objectForKey:@"list"] yy_modelToJSONString]];


        
        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        weakSelf.rankModel = [WQWFansteamRankModel yy_modelWithDictionary:d];
        [weakSelf reloadView];
        [weakSelf.dataSourceArray addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_FansteamRankCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("TTXQCLSA_FansteamRankCell")];

    [cell cellSetDataModel:self.dataSourceArray[indexPath.row] withIndex:indexPath.row];
    cell.backgroundColor = [UIColor clearColor];;
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    return kScaleWidth(72);
    
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    WQWFansListModel *qyParm_richModel = self.dataSourceArray[indexPath.row];
    [self openCard:qyParm_richModel.user_id];
}
- (void)openCard:(NSString *)userid {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = userid;

    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}


- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    
    NSString *text = [self.rankModel.fans_group_show isEqualToString:@"Y"]?@"没有看到粉丝哦":@"团长隐藏了粉丝团成员";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(16);
    return string;

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
}

- (void)reloadView {
    self.qyParm_hideButton.hidden = true;
    if ([self.baseModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
    }else{
        if ([self.rankModel.my_exists_flg isEqualToString:@"Y"]) {


            self.qyParm_hideButton.hidden = false;
            self.qyParm_hideButton.selected = ![self.rankModel.my_show isEqualToString:@"Y"];


        }
        QYCLA_FansteamPeopleView *view = self.footView.subviews[0];
        [view viewsetMyDataModel:self.rankModel];
    }
}

- (void)setRankHidden:(UIButton *)sender {
    [QYCLA_FansVM fansSetHideInfoSuc:self.baseModel.user_id qySucHandler:^(id  _Nonnull result) {
        [self reloadData];
    }];
}


@end
