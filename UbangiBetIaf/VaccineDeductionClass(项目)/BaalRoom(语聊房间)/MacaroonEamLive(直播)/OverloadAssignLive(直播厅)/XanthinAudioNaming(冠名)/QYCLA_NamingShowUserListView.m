
#import "QYCLA_NamingShowUserListView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SearchNavigationBar.h"
#import "QYCLA_RichSonRankCell.h"
#import "QYCLA_NamingSelectDateView.h"
#import "LEEAlert.h"

@interface YZENamingShowUserModel:NSObject
@property (nonatomic ,copy)NSString * naming_status;
@property (nonatomic ,copy)NSString * rank_score;
@property (nonatomic ,copy)NSString * user_id;
@property (nonatomic ,copy)NSString * user_number;
@property (nonatomic ,copy)NSString * user_nickname;
@property (nonatomic ,copy)NSString * user_avatar;
@end
@implementation YZENamingShowUserModel
@end



@interface YZENamingShowUserCell:UITableViewCell
@property (nonatomic, strong) YZENamingShowUserModel *qyParm_userModel;


@property (nonatomic, weak) UILabel *qyParm_nameLab;
@property (nonatomic, weak) UIImageView *qyParm_userImg;
@property (nonatomic, weak) UILabel *qyParm_subTitleLab;
@property (nonatomic, weak) UIImageView *qyParm_coinImg;
@property (nonatomic, weak) UIButton *qyParm_rightBtn;
@end

static NSString * const reuseId = @"YZENamingShowUserCell";
@implementation YZENamingShowUserCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZENamingShowUserCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZENamingShowUserCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_tapAvatar {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = self.qyParm_userModel.user_id;



    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}

- (void)qyFunc_setUpCell {
    
    UILabel *qyParm_indexLabel = [[UILabel alloc] init];
    qyParm_indexLabel.textColor = kTitleColor222;
    qyParm_indexLabel.font = kGlobelRegularFont(14);
    [self addSubview:qyParm_indexLabel];
    self.qyParm_nameLab = qyParm_indexLabel;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_userImg = qyParm_avatarImageView;
    
    
    UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
    qyParm_nickNameLabel.font = kGlobelRegularFont(12);
    qyParm_nickNameLabel.textColor = kTitleColor666;
    [self addSubview:qyParm_nickNameLabel];
    self.qyParm_subTitleLab = qyParm_nickNameLabel;
    
    UIImageView *qyParm_typeImageView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")]];


    [self addSubview:qyParm_typeImageView];
    self.qyParm_coinImg = qyParm_typeImageView;
    
    UIButton *right = [UIButton new];
    right.userInteractionEnabled = false;
    [right.titleLabel setFont:kGlobelRegularFont(12)];
    kCornerViewBorderRadius(right, kScaleWidth(12.5), 1, kThemeColor);
    [self addSubview:right];
    self.qyParm_rightBtn = right;
    
    
    qyParm_avatarImageView.whc_Size(kScaleWidth(44), kScaleWidth(44)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    qyParm_indexLabel.whc_TopSpaceEqualView(qyParm_avatarImageView).whc_LeftSpaceToView(kScaleWidth(9), qyParm_avatarImageView);
    qyParm_nickNameLabel.whc_BottomSpaceEqualView(qyParm_avatarImageView).whc_LeftSpaceEqualView(qyParm_indexLabel);
    qyParm_typeImageView.whc_LeftSpaceToView(4, qyParm_nickNameLabel).whc_CenterYToView(0, qyParm_nickNameLabel).whc_Size(kScaleWidth(15), kScaleWidth(15));
    right.whc_CenterY(0).whc_RightSpace(kMargin16).whc_Size(kScaleWidth(64), kScaleWidth(25));
}

- (void)setQyParm_userModel:(YZENamingShowUserModel *)qyParm_userModel{
    _qyParm_userModel = qyParm_userModel;
    
    [self.qyParm_userImg qyFunc_setImageWithUrl:qyParm_userModel.user_avatar];
    self.qyParm_nameLab.text = qyParm_userModel.user_nickname;
    if ([qyParm_userModel.naming_status isEqualToString:@"Y"]) {




        self.qyParm_subTitleLab.text = @"当前";
        self.qyParm_coinImg.hidden = true;
        [self.qyParm_rightBtn setTitleColor:kThemeColor forState:UIControlStateNormal];
        [self.qyParm_rightBtn setBackgroundColor:[UIColor whiteColor]];
        [self.qyParm_rightBtn setTitle:@"取消冠名" forState:UIControlStateNormal];
    }else{
        [self.qyParm_rightBtn setTitle:@"设为冠名" forState:UIControlStateNormal];
        [self.qyParm_rightBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [self.qyParm_rightBtn setBackgroundColor:kThemeColor];
        self.qyParm_subTitleLab.text = [NSString stringWithFormat:@"今天赠%@",qyParm_userModel.rank_score];
        self.qyParm_coinImg.hidden = false;
    }
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.qyParm_userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(22)];
}


@end



@interface QYCLA_NamingShowUserListView ()<YZESearchNavigationBarDelegate,UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) UIView *qyParm_promptView;

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
- (void)qyFunc_getData;

@property(nonatomic, copy) NSString *qyParm_keyWord;


@property(nonatomic, copy) NSString *qyParm_effective_time;



@property (nonatomic, weak) QYCLA_NamingSelectDateView *qyParm_NamingSelectView;

@end

@implementation QYCLA_NamingShowUserListView


        


- (void)setRoom_id:(NSString *)room_id{
    _room_id = room_id;
    [self qyFunc_getData];
}





- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString {
    
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString {
}



- (void)qyFunc_setUpRefresh {
    MJWeakSelf
    self.tableView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        [weakSelf qyFunc_getData];
    }];
}


- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    
    parameters[kHMD("keyword")] = self.qyParm_keyWord;

    if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;



    }
    parameters[@"page"] = @"1";




    parameters[kHMD("pagesize")] = @"100";



    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getRoomNamingList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [NSArray yy_modelArrayWithClass:[YZENamingShowUserModel class] json:[[data valueForKey:kHMD("row")]yy_modelToJSONString]];

        [weakSelf.dataSourceArray removeAllObjects];
        [weakSelf.dataSourceArray addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
        if (list.count > 0) {
            weakSelf.qyParm_promptView.hidden = true;
        }else{
            weakSelf.qyParm_promptView.hidden = false;
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [self.tableView.mj_header endRefreshing];
    } showLoading:NO];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZENamingShowUserCell *cell = [YZENamingShowUserCell qyFunc_cellWithTableView:tableView];
    [cell setQyParm_userModel:self.dataSourceArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    MJWeakSelf
    YZENamingShowUserModel *model = self.dataSourceArray[indexPath.row];
    if ([model.naming_status isEqualToString:@"Y"]) {




        [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:[NSString stringWithFormat:@"确认取消【%@】的冠名身份吗",model.user_nickname] leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
            [weakSelf setNaming:model.user_id :false];
        }];
    }else{
        BOOL qyParm_haveNaming = false;
        NSString *qyParm_userImg = @"";




        for (YZENamingShowUserModel *model in self.dataSourceArray) {
            if ([model.naming_status isEqualToString:@"Y"]) {




                qyParm_haveNaming = true;
                qyParm_userImg = model.user_avatar;
                break;
            }
        }
        if (qyParm_haveNaming) {
            UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(200), kScaleWidth(60))];
            UIImageView *qyParm_img  = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_icon_arrow"))];

            [view addSubview:qyParm_img];
            qyParm_img.whc_Center(0, 0);

            UIImageView *userImg1 = [[UIImageView alloc] init];
            [userImg1 qyFunc_setImageWithUrl:qyParm_userImg];
            [view addSubview:userImg1];
            userImg1.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_RightSpaceToView(kMargin16, qyParm_img).whc_CenterYToView(0, qyParm_img);

            UIImageView *userImg2 = [[UIImageView alloc] init];
            [userImg2 qyFunc_setImageWithUrl:model.user_avatar];
            [view addSubview:userImg2];
            userImg2.whc_SizeEqualView(userImg1).whc_LeftSpaceToView(kMargin16, qyParm_img).whc_CenterYToView(0, qyParm_img);
            kCornerViewBorderRadius(userImg1, kScaleWidth(30), 0, [UIColor whiteColor]);
            kCornerViewBorderRadius(userImg2, kScaleWidth(30), 0, [UIColor whiteColor]);

            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:@"确认更换冠名人？" leftTitle:@"取消" rightRititle:@"确认" rightAction:^{
                [weakSelf showSetNamingDate:model.user_id];
            }];
        }else{
            [self showSetNamingDate:model.user_id];
        }
    }
}

- (void)showSetNamingDate:(NSString *)userid {
    MJWeakSelf;
    if (!self.qyParm_NamingSelectView){
        QYCLA_NamingSelectDateView *view = [QYCLA_NamingSelectDateView new];
        view.size = CGSizeMake(kWidth, kScaleWidth(270));
        self.qyParm_NamingSelectView = view;
        [view qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(10)];
        [view setQyParm_timeCallBack:^(NSString * _Nonnull time) {
            weakSelf.qyParm_effective_time = time;
        }];
    }
    [self.qyParm_NamingSelectView setQyParm_sureClick:^{
        [weakSelf setNaming:userid :true];
    }];

    LEEAlert.actionsheet.config.
    LeeHeaderColor([UIColor clearColor]).
    LeeHeaderInsets(UIEdgeInsetsMake(0, 0, 0, 0)).
    LeeActionSheetBottomMargin(0).
    LeeCustomView(self.qyParm_NamingSelectView).
    LeeActionSheetBackgroundColor([UIColor whiteColor]).
    LeeMaxWidth(kWidth).
    LeeShow();
}



- (void)setNaming:(NSString *)user_id :(BOOL)isSetting{
    NSMutableDictionary *par = [@{kHMD("to_user_id"):user_id,@"room_id":self.room_id} mutableCopy];



    if (isSetting) {
        [par setObject:self.qyParm_effective_time.isNotBlank?self.qyParm_effective_time:@"1" forKey:kHMD("effective_time")];


    }
    [self requestNaming:par :isSetting];
}


- (void)requestNaming:(NSDictionary *)par :(BOOL)isSetting {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/settingNaming") pamameters:par qySucHandler:^(id  _Nonnull responseObject) {

        if (isSetting) {
            [Toast showTipsViewWithString:@"设置成功"];
        }else{
            [Toast showTipsViewWithString:@"已取消"];
        }
        [weakSelf qyFunc_getData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}





- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"设置房间冠名"];
    
    [self.qyParm_closeButton setImage:nil forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitle:@"取消" forState:UIControlStateNormal];
    [self.qyParm_closeButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    [self.qyParm_closeButton.titleLabel setFont:kGlobelRegularFont(14)];
    self.qyParm_closeButton.hidden = true;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(270) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    self.containerView.backgroundColor = [UIColor whiteColor];
    
    
        UITableView *tableView = [[UITableView alloc] init];
        tableView.dataSource = self;
        tableView.delegate = self;
        [tableView qyFunc_contentInsetAdjustmentBehavior];
        tableView.rowHeight =kScaleWidth(67);
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.backgroundColor = [UIColor whiteColor];
        self.tableView = tableView;

    
    [self.containerView insertSubview:tableView belowSubview:self.shadowView];
    
    
    UIView *view = [UIView new];
    [view setBackgroundColor:[UIColor whiteColor]];
    [self.containerView addSubview:view];
    self.qyParm_promptView = view;
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kListNullImage];

    [view addSubview:qyParm_img];
    qyParm_img.whc_Center(0, -kScaleWidth(30));
    UILabel *lab = [UILabel new];
    lab.numberOfLines = 0;
    lab.textAlignment = NSTextAlignmentCenter;
    lab.textColor = kTitleColor999;
    lab.font  = kGlobelRegularFont(14);
    lab.text = @"没有收到任何礼物，呜呜～";
    [view addSubview:lab];
    lab.whc_CenterX(0).whc_TopSpaceToView(kMargin16, qyParm_img);
    
    [view whc_AutoSize:0 top:0 right:0 bottom:0];

    
    
    
}

- (void)touchSave {
    [self qyFunc_hideView];
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat closeButtonW = kScaleWidth(55);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = kMargin16;
    CGFloat closeButtonY = (self.titleLabel.height - closeButtonH) * 0.5 + self.titleLabel.mj_y;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);

    
    CGFloat webX = kMargin16;
    CGFloat webY = TITLE_HEIGHT + kScaleWidth(5 );
    CGFloat webH = self.containerView.height - kSafeAreaBottomHeight - TITLE_HEIGHT - kScaleWidth(25 );
    CGFloat webW = self.containerView.width - webX * 2;
    self.tableView.frame = CGRectMake(webX, webY, webW, webH);
}



@end
