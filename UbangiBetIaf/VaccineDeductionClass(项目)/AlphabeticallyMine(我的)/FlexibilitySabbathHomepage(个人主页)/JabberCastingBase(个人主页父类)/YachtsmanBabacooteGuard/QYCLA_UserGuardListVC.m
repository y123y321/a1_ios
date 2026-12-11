
#import "QYCLA_UserGuardListVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_UserInfoBaseLevelView.h"
#import "QYCLA_SonRankModel.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_PrivateChatDetailManager.h"
#import "QYCLA_HomePageBaseController.h"
#import "QYCLA_XZLevelLabelView.h"

@interface YZEUserGuardHeaderView:UIView


@property (nonatomic, copy) NSString *qyParm_user_rank_show_flg;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, strong) UIImageView *qyParm_avatarImage;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UILabel *qyParm_countLab;

@property (strong, nonatomic) QYCLA_XZLevelLabelView *qyParm_levelView;


- (instancetype)initWithFrame:(CGRect)frame withIndex:(NSInteger)index;

- (void)setDataModel:(QYCLA_SonRankModel *)model;
@end
@implementation YZEUserGuardHeaderView

- (instancetype)initWithFrame:(CGRect)frame withIndex:(NSInteger)index{
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpView:index];
    }
    return self;
}

- (void)qyFunc_setUpView:(NSInteger)index{
    
    UIImageView *qyParm_avatarImage = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("rank_list_%ld"), index+1]]];

    [self addSubview:qyParm_avatarImage];
    self.qyParm_avatarImage = qyParm_avatarImage;

    
    UIImageView *bgImage = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("rank_list_%ld"), index+1]]];

    [self addSubview:bgImage];
    
    
    
    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kColor(0xffffff);
    qyParm_nameLab.font = kGlobelMediumFont(12);
    qyParm_nameLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_nameLab];
    self.qyParm_nameLab = qyParm_nameLab;
    
    UILabel *qyParm_countLab = [UILabel new];
    qyParm_countLab.textColor = kColor(0xffffff);
    qyParm_countLab.font = kGlobelMediumFont(12);
    [self addSubview:qyParm_countLab];
    self.qyParm_countLab = qyParm_countLab;

    UIImageView *qyParm_countImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_guard_icon")]];

    [self addSubview:qyParm_countImg];
    
    self.qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    self.qyParm_levelView.frame = CGRectMake(0, 0, 0, 0);
    [self addSubview:self.qyParm_levelView];

    
    qyParm_avatarImage.layer.masksToBounds = true;
    if (index == 0) {
        bgImage.whc_Size(kScaleWidth(91), kScaleWidth(87)).whc_TopSpace(0).whc_CenterX(0);
        qyParm_avatarImage.whc_Width(kScaleWidth(61));
        qyParm_avatarImage.layer.cornerRadius = kScaleWidth(61/2);
    }else{
        bgImage.whc_Size(kScaleWidth(80), kScaleWidth(74)).whc_TopSpace(kScaleWidth(87)/2).whc_CenterX(0);
        qyParm_avatarImage.whc_Width(kScaleWidth(53));
        qyParm_avatarImage.layer.cornerRadius = kScaleWidth(53/2);
    }
    qyParm_avatarImage.whc_HeightWidthRatio(1).whc_CenterToView(CGPointZero, bgImage);
    
    CGFloat nicknameH = kScaleWidth(20);
    qyParm_nameLab.whc_TopSpaceToView(4, bgImage).whc_LeftSpace(5).whc_RightSpace(5).whc_Height(nicknameH);
    
    qyParm_countLab.whc_TopSpaceToView(3, qyParm_nameLab).whc_Height(nicknameH).whc_CenterX(10);
    qyParm_countImg.whc_Size(kScaleWidth(22), kScaleWidth(16)).whc_CenterYToView(0, qyParm_countLab).whc_RightSpaceToView(1, qyParm_countLab);
    
    self.qyParm_levelView.whc_TopSpaceToView(7, qyParm_countLab).whc_CenterX(0);//.whc_LeadingSpaceEqualView(bgImage);//.whc_CenterX(0);



}

- (void)setDataModel:(QYCLA_SonRankModel *)model{
    self.hidden = false;
    QYCLA_SonRankModel *qyParm_rankModel = model;
    self.qyParm_user_rank_show_flg = qyParm_rankModel.user_rank_show_flg;
    self.user_id = model.user_id;
    [self.qyParm_avatarImage qyFunc_setImageWithUrl:qyParm_rankModel.user_avatar];
    self.qyParm_nameLab.text = qyParm_rankModel.user_nickname;
    self.qyParm_countLab.text = qyParm_rankModel.rank_score;
    [self.qyParm_levelView setLevle:model.user_rich_level qyParm_user_charm_level:model.user_charm_level KnighthoodUrl:model.user_nobility_source qyParm_userNum:model.user_number role:@"" medal:@"" qyParm_isNew:@""];




    


}
@end

@interface YZEUserGuardCell : UITableViewCell
@property (nonatomic, strong) UIImageView *qyParm_avatarImage;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (nonatomic, strong) UILabel *qyParm_countLab;
@property (nonatomic, strong) UILabel *qyParm_indexLab;

@property (nonatomic, strong) QYCLA_UserInfoBaseLevelView *qyParm_levelView;

- (void)setDataModel:(QYCLA_SonRankModel *)model with:(NSInteger)index;
@end

@implementation YZEUserGuardCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIImageView *qyParm_avatarImage = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("rank_list_2")]];

    [self addSubview:qyParm_avatarImage];
    self.qyParm_avatarImage = qyParm_avatarImage;

    
    UILabel *qyParm_indexLab = [UILabel new];
    qyParm_indexLab.textColor = kColor(0x2b273a);
    qyParm_indexLab.font = kGlobelMediumFont(16);
    [self addSubview:qyParm_indexLab];
    self.qyParm_indexLab = qyParm_indexLab;
    
    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kColor(0x2b273a);
    qyParm_nameLab.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_nameLab];
    self.qyParm_nameLab = qyParm_nameLab;
    
    UILabel *qyParm_countLab = [UILabel new];
    qyParm_countLab.textColor = kTitleColor666;
    qyParm_countLab.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_countLab];
    self.qyParm_countLab = qyParm_countLab;

    UIImageView *qyParm_countImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_guard_icon")]];

    [self addSubview:qyParm_countImg];
    
    QYCLA_UserInfoBaseLevelView *qyParm_levelView = [QYCLA_UserInfoBaseLevelView new];
    [self addSubview:qyParm_levelView];
    self.qyParm_levelView = qyParm_levelView;
    
    CGFloat margin = kScaleWidth(10);
    qyParm_indexLab.whc_LeftSpace(margin).whc_CenterY(0);
    qyParm_avatarImage.whc_LeftSpaceToView(margin, qyParm_indexLab).whc_Size(kScaleWidth(40), kScaleWidth(40)).whc_CenterY(0);
    qyParm_avatarImage.layer.masksToBounds = true;
    qyParm_avatarImage.layer.cornerRadius = kScaleWidth(40/2);
    
    qyParm_countLab.whc_RightSpace(margin).whc_CenterY(0);
    qyParm_countImg.whc_Size(kScaleWidth(22), kScaleWidth(16)).whc_CenterYToView(0, qyParm_countLab).whc_RightSpaceToView(1, qyParm_countLab);

    qyParm_nameLab.whc_TopSpaceEqualView(qyParm_avatarImage).whc_LeftSpaceToView(margin, qyParm_avatarImage);
        
    qyParm_levelView.whc_TopSpaceToView(14, qyParm_nameLab).whc_LeadingSpaceEqualView(qyParm_nameLab);
}

- (void)setDataModel:(QYCLA_SonRankModel *)model with:(NSInteger)index{
    QYCLA_SonRankModel *qyParm_rankModel = model;
    [self.qyParm_avatarImage qyFunc_setImageWithUrl:qyParm_rankModel.user_avatar];
    self.qyParm_nameLab.text = qyParm_rankModel.user_nickname;
    self.qyParm_countLab.text = qyParm_rankModel.rank_score;
    [self.qyParm_indexLab setText:[NSString stringWithFormat:kHMD("%ld"),index + 4]];


    
    [self.qyParm_levelView setQyParm_levelImg:model.user_rich_level qyParm_charm:model.user_charm_level jw:model.user_nobility_source qyParm_num:model.user_number];
}

@end


@interface QYCLA_UserGuardListVC ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) NSArray <YZEUserGuardHeaderView*>*qyParm_headerViewArr;

@property (nonatomic, strong) UITableView *tableView;

@property (nonatomic, strong) UIView *qyParm_footView;
@property (nonatomic, strong) UILabel *qyParm_myIndexLab;

@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;

@end

@implementation QYCLA_UserGuardListVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"守护总榜";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    
    UIImageView *qyParm_img = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"rank_all_background"]];

    [self.view addSubview:qyParm_img];
    
    [qyParm_img mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.offset(0);
        make.height.offset(kScaleWidth(440));
    }];
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    
    NSMutableArray *viewArr = [NSMutableArray array];
    for (int i = 0; i<3 ; i++) {
        YZEUserGuardHeaderView *view = [[YZEUserGuardHeaderView alloc]initWithFrame:CGRectZero withIndex:i];
        [self.view addSubview:view];
        CGFloat left = kWidth/3 *2;
        if (i == 0) {
            left = kWidth/3;
        }else if (i == 1){
            left = 0;
        }
        view.whc_Size(kWidth/3, kScaleWidth(200)).whc_TopSpace(kNavigationBarHeight + 5).whc_LeftSpace(left);
        view.hidden = true;
        [viewArr addObject:view];
        view.userInteractionEnabled = true;
        [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            if ([view.qyParm_user_rank_show_flg isEqualToString:@"N"]) {




                return;
            }
            [self pushUser:view.user_id];
        }]];
    }
    self.qyParm_headerViewArr = viewArr;
    
    [self.view addSubview:self.tableView];
    self.tableView.bounces = false;
    self.tableView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpace(kNavigationBarHeight + 10 + kScaleWidth(200)).whc_Height(0);
    self.tableView.layer.cornerRadius = 12;
    [self getData];
    
    [self.view addSubview:self.qyParm_footView];
    self.qyParm_footView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(70));
}


- (void)getData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/userCoin") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:kHMD("rank")];

        NSMutableArray *headerArray = [NSMutableArray array];
        [self.dataSourceArray removeAllObjects];
        NSInteger last_rank_score = 0;
        for (NSInteger i = 0; i < list.count; i++) {
            QYCLA_SonRankModel *rank = [QYCLA_SonRankModel qyFunc_modelWithJson:list[i]];
            rank.rankIndex = i ;
            rank.last_rank_score = last_rank_score;
            last_rank_score = [rank.rank_score integerValue];
            if (i <= 2) {
                [headerArray addObject:rank];
            } else {
                [self.dataSourceArray addObject:rank];
            }
        }
        CGFloat height = kScaleWidth(77) * self.dataSourceArray.count;
        if (kHeight - kSafeAreaBottomHeight - kScaleWidth(70) < kNavigationBarHeight + 10 + kScaleWidth(200) + height) {
            self.tableView.whc_BottomSpace(kScaleWidth(70) - 12);
        }else{
            self.tableView.whc_Height(height);
        }
        [self.tableView reloadData];
        for (int i = 0; i<headerArray.count; i++) {
            QYCLA_SonRankModel *model = headerArray[i];
            [self.qyParm_headerViewArr[i]setDataModel:model];
        }
        NSString *index = [data valueForKey:kHMD("my_index")];

        [self.qyParm_myIndexLab setText:index.isNotBlank?index:@"未上榜"];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)pushUser:(NSString *)userID {

    NSString *user_id = userID;
    QYCLA_HomePageBaseController *homePage = [[QYCLA_HomePageBaseController alloc] init];
    homePage.user_id = user_id;
    [self.navigationController pushViewController:homePage animated:YES];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(77);
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    YZEUserGuardCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("YZEUserGuardCell")];


    [cell setDataModel:self.dataSourceArray[indexPath.row] with:indexPath.row];
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_SonRankModel *model = self.dataSourceArray[indexPath.row];
    
    
    if ([model.user_rank_show_flg isEqualToString:@"N"]) {




        return;
    }
    [self pushUser:model.user_id];
}

- (void)qyFunc_touchGift {
    [self.qyParm_giftView qyFunc_showView];
}


- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]init];
        _tableView.delegate = self;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.dataSource = self;
        _tableView.showsVerticalScrollIndicator = false;
        [_tableView registerClass:[YZEUserGuardCell class] forCellReuseIdentifier:kHMD("YZEUserGuardCell")];


    }
    return _tableView;;
}


- (UIView *)qyParm_footView{
    if (!_qyParm_footView) {
        UIView *footV = [UIView new];
        footV.backgroundColor = [UIColor whiteColor];

        QYCLA_GradientButton *qyParm_giftButton = [[QYCLA_GradientButton alloc] init];
        qyParm_giftButton.layer.masksToBounds = true;
        qyParm_giftButton.layer.cornerRadius = kScaleWidth(17);

        qyParm_giftButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
        [qyParm_giftButton.titleLabel setFont:kGlobelRegularFont(12)];
        qyParm_giftButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
        [qyParm_giftButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
        [qyParm_giftButton setTitle:@"送礼" forState:UIControlStateNormal];
        [qyParm_giftButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("homepage_private_gift")] forState:UIControlStateNormal];

        [qyParm_giftButton addTarget:self action:@selector(qyFunc_touchGift) forControlEvents:UIControlEventTouchUpInside];
        [footV addSubview:qyParm_giftButton];
        qyParm_giftButton.whc_RightSpace(kMargin15).whc_CenterY(0).whc_Size(kScaleWidth(80), kScaleWidth(34));
        

        
        
        UILabel *indexL = [UILabel new];
        indexL.font = kGlobelRegularFont(13);
        indexL.textColor = kTitleColor222;
        indexL.textAlignment = NSTextAlignmentCenter;
        [footV addSubview:indexL];
        indexL.whc_LeftSpace(0).whc_CenterY(0).whc_Width(50);
        self.qyParm_myIndexLab = indexL;
        
        
        QYCLA_UserModel *model = [QYCLA_UserDefaults qyFunc_getUserModel];
        UIImageView *user_img = [UIImageView new];
        [user_img qyFunc_setImageWithUrl:model.user_avatar];
        user_img.layer.masksToBounds = true;
        user_img.layer.cornerRadius = kScaleWidth(22);
        [footV addSubview:user_img];
        user_img.whc_LeftSpaceToView(2, indexL).whc_Size(kScaleWidth(44), kScaleWidth(44)).whc_CenterY(0);
        
        UILabel *qyParm_nameLab = [UILabel new];
        qyParm_nameLab.font = kGlobelRegularFont(12);
        [qyParm_nameLab setText:model.user_nickname];
        [footV addSubview:qyParm_nameLab];
        qyParm_nameLab.whc_LeftSpaceToView(8, user_img).whc_TopSpaceEqualView(user_img);
        
        QYCLA_UserInfoBaseLevelView *levView = [QYCLA_UserInfoBaseLevelView new];
        [footV addSubview:levView];

        levView.whc_TopSpaceToView(14, qyParm_nameLab).whc_LeftSpaceEqualView(qyParm_nameLab);
        [levView setQyParm_levelImg:model.user_rich_level qyParm_charm:model.user_charm_level jw:model.user_nobility_source qyParm_num:model.user_number];
        
        _qyParm_footView = footV;
    }
    return _qyParm_footView;
}


- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.user_id = self.user_id;
        [qyParm_giftView qyFunc_recieveUserWithUser_avatar:self.user_avatar user_nickname:self.user_nickname];
        [self.view addSubview:qyParm_giftView];
        _qyParm_giftView = qyParm_giftView;
        
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
            [Toast showTipsViewWithString:@"赠送成功!"];

            NSMutableDictionary *gift = [NSMutableDictionary dictionary];
            gift[kHMD("charmAddNum")] = qyParm_detailModel.charm_exp;

            gift[@"giftId"] = qyParm_detailModel.gift_id;

            gift[kHMD("giftLogo")] = qyParm_detailModel.gift_logo;

            gift[kHMD("giftName")] = qyParm_detailModel.gift_name;

            gift[kHMD("giftNum")] = qyParm_detailModel.gift_number;

            gift[kHMD("richAddNum")] = qyParm_detailModel.rich_exp;

            
            NSMutableDictionary *dataDic = [NSMutableDictionary dictionary];
            dataDic[kHMD("gift")] = gift;

            dataDic[@"msgType"] = kHMD("gift");



            dataDic[@"content"] = [NSString stringWithFormat:@"赠送礼物%@", qyParm_detailModel.gift_name];
            [self qyFunc_sendMessageWithParameters:dataDic];
        };
    }
    return _qyParm_giftView;
}


- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters {
    
    NSMutableDictionary *qyParm_toUser = [NSMutableDictionary dictionary];
    qyParm_toUser[@"user_avatar"] = self.user_avatar;


    qyParm_toUser[@"user_id"] = self.user_id;



    qyParm_toUser[@"user_nickname"] = self.user_nickname;


    
    [QYCLA_PrivateChatDetailManager qyFunc_sendMessageWithParameters:parameters qyParm_toUser:qyParm_toUser prepareHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    } qySucHandler:^(QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
        [self getData];
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOSendBySelfNotInPrivateChatSuccessNotification object:parameters];
    } failHandler:^(int code, NSString * _Nonnull msg, QYCLA_PrivateChatDetailBaseModel * _Nonnull qyParm_chatModel) {
    }];
}


- (void)back {
    [self.navigationController popViewControllerAnimated:YES];
}




- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}





@end
