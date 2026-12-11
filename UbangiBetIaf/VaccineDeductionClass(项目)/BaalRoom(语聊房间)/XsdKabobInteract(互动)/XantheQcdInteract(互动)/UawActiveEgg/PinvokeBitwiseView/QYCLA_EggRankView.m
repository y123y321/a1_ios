
#import "QYCLA_EggRankView.h"

@interface YZEEggRankFlutterModel : NSObject
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *gift_name;
@property (nonatomic, copy) NSString *gift_number;
@property (nonatomic, copy) NSString *gift_id;
@end

@implementation YZEEggRankFlutterModel


@end


@interface YZEEggRankListModel : NSObject
@property (nonatomic, copy) NSString *user_rank_show_flg;
@property (nonatomic, assign) NSInteger total_coin;
@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_nickname;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *total_number;
@property (nonatomic, assign) NSInteger sweet_diffrence_value;
@end

@implementation YZEEggRankListModel


@end

@class YZEEggRankListView;
@interface YZEEggRankCategoryModel : NSObject

@property (nonatomic, copy) NSString *category;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, strong) YZEEggRankListView *qyParm_listView;
@end

@implementation YZEEggRankCategoryModel

+ (instancetype)qyFunc_modelWithCategory:(NSString *)category title:(NSString *)title  {
    
    YZEEggRankCategoryModel *model = [[YZEEggRankCategoryModel alloc] init];
    model.category = category;
    model.title = title;
 
    
    return model;
}

@end

@interface YZEEggRankFlutterView : UIView

@property (nonatomic, weak) UILabel *qyParm_flutterLabel;

@end

@implementation YZEEggRankFlutterView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *qyParm_flutterLabel = [[UILabel alloc] init];
    qyParm_flutterLabel.textColor = kThemeColor;
    qyParm_flutterLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_flutterLabel];
    self.qyParm_flutterLabel = qyParm_flutterLabel;
}

- (void)qyFunc_setViewDataWithModel:(YZEEggRankFlutterModel *)model {
    
    self.qyParm_flutterLabel.text = [NSString stringWithFormat:@"%@获得%@%@个", model.user_nickname, model.gift_name, model.gift_number];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat flutterLabelX = kScaleWidth(17);
    CGFloat flutterLabelY = 0;
    CGFloat flutterLabelW = self.width - flutterLabelX * 2;
    CGFloat flutterLabelH = self.height - flutterLabelY * 2;
    self.qyParm_flutterLabel.frame = CGRectMake(flutterLabelX, flutterLabelY, flutterLabelW, flutterLabelH);
    
}

@end

@interface YZEEggRankListHeaderSingleView : UIView

@property (nonatomic, weak) UIImageView *qyParm_rankImageView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, assign) NSInteger rank;
@property (nonatomic, strong) YZEEggRankListModel *model;
@end

@implementation YZEEggRankListHeaderSingleView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UIImageView *qyParm_rankImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_rankImageView];
    self.qyParm_rankImageView = qyParm_rankImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
}

- (void)qyFunc_tapAvatar {
    
    if ([self.model.user_rank_show_flg isEqualToString:@"Y"]) {




        
        NSMutableDictionary *data = [NSMutableDictionary dictionary];
        data[@"user_id"] = self.model.user_id;



        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
        
    }
    
}

- (void)setRank:(NSInteger)rank {
    _rank = rank;
    
    self.qyParm_rankImageView.image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("egg_rank_%ld"), self.rank]];

}

- (void)qyFunc_setViewDataWithModel:(YZEEggRankListModel *)model {
    self.model = model;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat rankImageViewY = 0;
    
    CGFloat rankImageViewW = kScaleWidth(39);
    CGFloat rankImageViewH = kScaleWidth(55);
    
    if (self.rank == 1) {
        rankImageViewW = kScaleWidth(51);
        rankImageViewH = kScaleWidth(68);
    }
    
    CGFloat rankImageViewX = (self.width - rankImageViewW) * 0.5;
    
    self.qyParm_rankImageView.frame = CGRectMake(rankImageViewX, rankImageViewY, rankImageViewW, rankImageViewH);
    
    
    CGFloat avatarImageViewW = kScaleWidth(37);
    CGFloat avatarImageViewH = kScaleWidth(37);
    
    if (self.rank == 1) {
        avatarImageViewW = kScaleWidth(49);
        avatarImageViewH = kScaleWidth(49);
    }
    
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = self.qyParm_rankImageView.bottom - kScaleWidth(1) - avatarImageViewH;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat nicknameLabelX = 0;
    CGFloat nicknameLabelY = self.qyParm_rankImageView.bottom + kScaleWidth(11);
    CGFloat nicknameLabelW = self.width - nicknameLabelX * 2;
    CGFloat nicknameLabelH = kScaleWidth(14);
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
}


@end


@interface YZEEggRankListHeaderView : UIView

@property (nonatomic, weak) UIImageView *qyParm_backgroundImageView;
@property (nonatomic, weak) YZEEggRankListHeaderSingleView *qyParm_topOne;
@property (nonatomic, weak) YZEEggRankListHeaderSingleView *qyParm_topTwo;
@property (nonatomic, weak) YZEEggRankListHeaderSingleView *qyParm_topThree;

@property (nonatomic, strong) NSArray *qyParm_rankViewArray;

@end

@implementation YZEEggRankListHeaderView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_backgroundImageView = [[UIImageView alloc] init];
    qyParm_backgroundImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("egg_rank_background")];

    [self addSubview:qyParm_backgroundImageView];
    self.qyParm_backgroundImageView = qyParm_backgroundImageView;
    
    YZEEggRankListHeaderSingleView *qyParm_topOne = [[YZEEggRankListHeaderSingleView alloc] init];
    qyParm_topOne.rank = 1;
    qyParm_topOne.hidden = YES;
    [self addSubview:qyParm_topOne];
    self.qyParm_topOne = qyParm_topOne;
    
    
    YZEEggRankListHeaderSingleView *qyParm_topTwo = [[YZEEggRankListHeaderSingleView alloc] init];
    qyParm_topTwo.rank = 2;
    qyParm_topTwo.hidden = YES;
    [self addSubview:qyParm_topTwo];
    self.qyParm_topTwo = qyParm_topTwo;
    
    YZEEggRankListHeaderSingleView *qyParm_topThree = [[YZEEggRankListHeaderSingleView alloc] init];
    qyParm_topThree.rank = 3;
    qyParm_topThree.hidden = YES;
    [self addSubview:qyParm_topThree];
    self.qyParm_topThree = qyParm_topThree;
    
    self.qyParm_rankViewArray = @[qyParm_topOne, qyParm_topTwo, qyParm_topThree];
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array {
    
    for (YZEEggRankListHeaderSingleView *view in self.qyParm_rankViewArray) {
        view.hidden = YES;
    }
    
    for (NSInteger i = 0; i < array.count; i++) {
        
        
        YZEEggRankListHeaderSingleView *view = self.qyParm_rankViewArray[i];
        view.hidden = NO;
        
        YZEEggRankListModel *model = array[i];
        
        [view qyFunc_setViewDataWithModel:model];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat backgroundImageViewH = kScaleWidth(142);
    CGFloat backgroundImageViewX = 0;
    CGFloat backgroundImageViewY = (self.height - backgroundImageViewH);
    CGFloat backgroundImageViewW = self.width - backgroundImageViewX * 2;
    self.qyParm_backgroundImageView.frame = CGRectMake(backgroundImageViewX, backgroundImageViewY, backgroundImageViewW, backgroundImageViewH);
    
    
    CGFloat topOneW = kScaleWidth(100);
    CGFloat topOneX = (self.width - topOneW) * 0.5;
    CGFloat topOneY = kScaleWidth(17);
    CGFloat topOneH = kScaleWidth(100);
    self.qyParm_topOne.frame = CGRectMake(topOneX, topOneY, topOneW, topOneH);
    
    CGFloat topTwoX = kScaleWidth(10);
    CGFloat topTwoY = kScaleWidth(45);
    CGFloat topTwoW = kScaleWidth(100);
    CGFloat topTwoH = kScaleWidth(90);
    self.qyParm_topTwo.frame = CGRectMake(topTwoX, topTwoY, topTwoW, topTwoH);
    
    
    CGFloat topThreeW = kScaleWidth(100);
    CGFloat topThreeX = self.width - topThreeW - kScaleWidth(10);
    CGFloat topThreeY = kScaleWidth(45);
    CGFloat topThreeH = kScaleWidth(90);
    self.qyParm_topThree.frame = CGRectMake(topThreeX, topThreeY, topThreeW, topThreeH);
    
}

@end

@interface YZEEggRankListCell : UITableViewCell
@property (nonatomic, weak) UIImageView *qyParm_rankImageView;
@property (nonatomic, weak) UILabel *qyParm_rankLabel;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *qyParm_coinImageView;
@property (nonatomic, weak) UILabel *qyParm_worthLabel;
@property (nonatomic, weak) UILabel *qyParm_differenceValueLabel;
@property (nonatomic, strong) YZEEggRankListModel *model;
@end

@implementation YZEEggRankListCell

static NSString *const reuseId = @"YZEEggRankListCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEEggRankListCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEEggRankListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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

- (void)qyFunc_setUpCell {
    
    
    UILabel *qyParm_rankLabel = [[UILabel alloc] init];
    qyParm_rankLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_rankLabel.textColor = kTitleColor222;
    qyParm_rankLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_rankLabel];
    self.qyParm_rankLabel = qyParm_rankLabel;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UILabel *qyParm_worthLabel = [[UILabel alloc] init];
    qyParm_worthLabel.textColor = kThemeColor;
    qyParm_worthLabel.font = kGlobelRegularFont(14);
    qyParm_worthLabel.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:qyParm_worthLabel];
    self.qyParm_worthLabel = qyParm_worthLabel;
    
    UIImageView *qyParm_coinImageView = [[UIImageView alloc] init];
    qyParm_coinImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


    [self.contentView addSubview:qyParm_coinImageView];
    self.qyParm_coinImageView = qyParm_coinImageView;
    
    UILabel *qyParm_differenceValueLabel = [[UILabel alloc] init];
    qyParm_differenceValueLabel.text = @"距前1名";
    qyParm_differenceValueLabel.textAlignment = NSTextAlignmentRight;
    qyParm_differenceValueLabel.textColor = kTitleColor999;
    qyParm_differenceValueLabel.font = kGlobelRegularFont(10);
    [self.contentView addSubview:qyParm_differenceValueLabel];
    self.qyParm_differenceValueLabel = qyParm_differenceValueLabel;
    
    
    qyParm_differenceValueLabel.hidden = true;
    qyParm_coinImageView.hidden = true;
    qyParm_worthLabel.hidden = true;

}

- (void)qyFunc_setCellDataWithModel:(YZEEggRankListModel *)model index:(NSInteger)index {
    self.model = model;
    

        
        self.qyParm_rankLabel.text = [NSString stringWithFormat:kHMD("%ld"), index + 4];


    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
  
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    self.qyParm_worthLabel.text = [NSString stringWithFormat:kHMD("%ld"), model.sweet_diffrence_value];


    
}

- (void)qyFunc_tapAvatar {
    
    if ([self.model.user_rank_show_flg isEqualToString:@"Y"]) {




        
        NSMutableDictionary *data = [NSMutableDictionary dictionary];
        data[@"user_id"] = self.model.user_id;



        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
        
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat rankImageViewW = kScaleWidth(22);
    CGFloat rankImageViewH = kScaleWidth(22);
    CGFloat rankImageViewX = kScaleWidth(15);
    CGFloat rankImageViewY = (self.height - rankImageViewH) * 0.5;
    self.qyParm_rankLabel.frame = CGRectMake(rankImageViewX, rankImageViewY, rankImageViewW, rankImageViewH);
    
    
    CGFloat avatarImageViewW = kScaleWidth(31);
    CGFloat avatarImageViewH = kScaleWidth(31);
    CGFloat avatarImageViewX = self.qyParm_rankLabel.right + kScaleWidth(5);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat nicknameLabelX = self.qyParm_avatarImageView.right + kScaleWidth(14);
    CGFloat nicknameLabelY = 0;
    CGFloat nicknameLabelW = kScaleWidth(150);
    CGFloat nicknameLabelH = self.height - nicknameLabelY * 2;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    
    CGFloat differenceValueLabelH = kScaleWidth(12);
    CGFloat coinImageViewH = kScaleWidth(15);
    CGFloat margin = kScaleWidth(4);
    
    CGFloat coinImageViewW = kScaleWidth(15);
    CGFloat coinImageViewX = self.width - kScaleWidth(16) - coinImageViewW;
    CGFloat coinImageViewY = (self.height - coinImageViewH - differenceValueLabelH - margin) * 0.5;
    self.qyParm_coinImageView.frame = CGRectMake(coinImageViewX, coinImageViewY, coinImageViewW, coinImageViewH);
    
    CGFloat worthLabelW = kScaleWidth(100);
    CGFloat worthLabelX = self.qyParm_coinImageView.left - kScaleWidth(12) - worthLabelW;
    CGFloat worthLabelY = coinImageViewY;
    CGFloat worthLabelH = coinImageViewH;
    self.qyParm_worthLabel.frame = CGRectMake(worthLabelX, worthLabelY, worthLabelW, worthLabelH);
    
    
    CGFloat differenceValueLabelW = kScaleWidth(100);
    CGFloat differenceValueLabelX = self.width - kScaleWidth(16) - differenceValueLabelW;
    CGFloat differenceValueLabelY = self.qyParm_coinImageView.bottom + margin;
    self.qyParm_differenceValueLabel.frame = CGRectMake(differenceValueLabelX, differenceValueLabelY, differenceValueLabelW, differenceValueLabelH);
}

@end


@interface YZEEggRankListView : UIView<UITableViewDataSource>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) YZEEggRankListHeaderView *qyParm_headerView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, weak) UIImageView *qyParm_defaultImageView;
@property (nonatomic, weak) UILabel *qyParm_defaultLabel;
@property (nonatomic, assign) NSInteger qyParm_lastVaue;
@end

@implementation YZEEggRankListView

- (instancetype)init {
    
    if (self = [super init]) {
        self.qyParm_lastVaue = 0;
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_defaultImageView = [[UIImageView alloc] init];
    qyParm_defaultImageView.image = kListNullImage;

    [self addSubview:qyParm_defaultImageView];
    self.qyParm_defaultImageView = qyParm_defaultImageView;
    
    UILabel *qyParm_defaultLabel = [[UILabel alloc] init];
    qyParm_defaultLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_defaultLabel.font = kGlobelRegularFont(11);
    qyParm_defaultLabel.textColor = kTitleColor999;
    qyParm_defaultLabel.text = @"暂时没有榜单哦～";
    [self addSubview:qyParm_defaultLabel];
    self.qyParm_defaultLabel = qyParm_defaultLabel;
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.rowHeight = kScaleWidth(48);
    tableView.backgroundColor = [UIColor clearColor];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self addSubview:tableView];
    self.tableView = tableView;
    
    YZEEggRankListHeaderView *qyParm_headerView = [[YZEEggRankListHeaderView alloc] init];
    tableView.tableHeaderView = qyParm_headerView;
    self.qyParm_headerView = qyParm_headerView;
}

- (void)setCategory:(NSString *)category {
    _category = category;
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = category;



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/rank/egg") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *array = [data valueForKey:kHMD("rank")];

       
        if (array.count > 0) {
            self.qyParm_defaultLabel.hidden = YES;
            self.qyParm_defaultImageView.hidden = YES;
            self.tableView.hidden = NO;
        } else {
            self.qyParm_defaultLabel.hidden = NO;
            self.qyParm_defaultImageView.hidden = NO;
            self.tableView.hidden = YES;
        }
        
        
        [self.dataSourceArray removeAllObjects];
        
        NSMutableArray *topThreeArray = [NSMutableArray array];
        
        for (NSInteger i = 0; i < array.count; i++) {
            
            YZEEggRankListModel *model = [YZEEggRankListModel qyFunc_modelWithJson:array[i]];
            
            model.sweet_diffrence_value = self.qyParm_lastVaue - model.total_coin;
            
            self.qyParm_lastVaue = model.total_coin;
            
            if (i <= 2) {
                [topThreeArray addObject:model];
            } else {
                [self.dataSourceArray addObject:model];
            }
            
        }
        
        
        
        [self.tableView reloadData];
        
        [self.qyParm_headerView qyFunc_setViewDataWithArray:topThreeArray];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
        
    }];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEEggRankListCell *cell = [YZEEggRankListCell qyFunc_cellWithTableView:tableView];
    
    NSInteger index = indexPath.row;
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[index] index:index];
    
    return cell;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
 
    self.tableView.frame = self.bounds;
    
    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(146);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    self.tableView.tableHeaderView = self.qyParm_headerView;
    
    CGFloat defaultLabelH = kScaleWidth(13);
    CGFloat defaultImageViewH = kScaleWidth(95);
    CGFloat margin = kScaleWidth(11);
    
    CGFloat defaultImageViewW = kScaleWidth(95);
    CGFloat defaultImageViewX = (self.width - defaultImageViewW) * 0.5;
    CGFloat defaultImageViewY = 0 + (self.height - defaultLabelH - defaultImageViewH - margin) * 0.5;
    self.qyParm_defaultImageView.frame = CGRectMake(defaultImageViewX, defaultImageViewY, defaultImageViewW, defaultImageViewH);
    
    CGFloat defaultLabelX = 0;
    CGFloat defaultLabelY = self.qyParm_defaultImageView.bottom + margin;
    CGFloat defaultLabelW = self.width - defaultLabelX * 2;
    self.qyParm_defaultLabel.frame = CGRectMake(defaultLabelX, defaultLabelY, defaultLabelW, defaultLabelH);
    
}

@end



@interface QYCLA_EggRankView ()<UIScrollViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UIView *titleView;
@property (nonatomic, weak) UIView *qyParm_flutterView;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@property (nonatomic, strong) NSArray *qyParm_modelArray;
@property (nonatomic, strong) NSMutableArray *qyParm_listViewArray;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, strong) NSMutableArray *needFlutterArray;
@property (nonatomic, strong) NSMutableArray *qyParm_totalFlutterArray;


@end


@implementation QYCLA_EggRankView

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

- (void)qyFunc_getDataWithRoom_id:(NSString *)room_id {

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/egg/rewardLog") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *array = [data valueForKey:kHMD("egg_gift_log")];

        
      
        for (NSDictionary *dic in array) {
            
            YZEEggRankFlutterModel *model = [YZEEggRankFlutterModel qyFunc_modelWithJson:dic];
            
            [self.qyParm_totalFlutterArray addObject:model];
        }
      
        [self.needFlutterArray addObjectsFromArray:self.qyParm_totalFlutterArray];
      
        [self qyFunc_startAnimation];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
       
        
    }];

}

- (void)qyFunc_setUpView {
   
    
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(398) + kSafeAreaBottomHeight;
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = self.height;
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kRGBColor(0xffffff, 1.0);
    [self addSubview:containerView];
    self.containerView = containerView;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    
    CGFloat titleViewW = kScaleWidth(340);
    CGFloat titleViewX = (self.containerView.width - titleViewW) * 0.5;
    CGFloat titleViewY = 0;
    CGFloat titleViewH = kScaleWidth(45);
    CGRect titleViewF = CGRectMake(titleViewX, titleViewY, titleViewW, titleViewH);
    UIView *titleView = [[UIView alloc] init];
    titleView.frame = titleViewF;
    [containerView addSubview:titleView];
    self.titleView = titleView;
    
    CGFloat flutterViewX = 0;
    CGFloat flutterViewY = self.titleView.bottom;
    CGFloat flutterViewW = self.containerView.width - flutterViewX * 2;
    CGFloat flutterViewH = kScaleWidth(35);
    CGRect flutterViewF = CGRectMake(flutterViewX, flutterViewY, flutterViewW, flutterViewH);
    UIView *qyParm_flutterView = [[UIView alloc] init];
    qyParm_flutterView.frame = flutterViewF;
    qyParm_flutterView.clipsToBounds = YES;
    qyParm_flutterView.backgroundColor = kThemeAlphaColor(0.1);
    [containerView addSubview:qyParm_flutterView];
    self.qyParm_flutterView = qyParm_flutterView;
    
    CGFloat closeButtonW = kScaleWidth(33);
    CGFloat closeButtonH = kScaleWidth(33);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(6);
    CGFloat closeButtonY = kScaleWidth(6);
    CGRect closeButtonF = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    qyParm_closeButton.frame = closeButtonF;
    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewY = self.qyParm_flutterView.bottom;
    CGFloat scrollViewW = self.containerView.width - scrollViewX * 2;
    CGFloat scrollViewH = self.containerView.height - scrollViewY - kSafeAreaBottomHeight;
    CGRect scrollViewF = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.frame = scrollViewF;
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.pagingEnabled = YES;
    scrollView.delegate = self;
    scrollView.bounces = NO;
    [containerView addSubview:scrollView];
    self.scrollView = scrollView;
    

    NSUInteger count = self.qyParm_modelArray.count;
    
    scrollView.contentSize = CGSizeMake(self.containerView.width * count, 0);
    
    
    for (NSInteger i = 0; i < self.qyParm_modelArray.count; i++) {
        
        YZEEggRankCategoryModel *categoryModel = self.qyParm_modelArray[i];
        
        CGFloat listViewW = scrollViewW;
        CGFloat listViewX = i * scrollViewW;
        CGFloat listViewY = 0;
        CGFloat listViewH = scrollViewH - listViewY * 2;
        CGRect listViewF = CGRectMake(listViewX, listViewY, listViewW, listViewH);
        
        YZEEggRankListView *qyParm_listView = [[YZEEggRankListView alloc] init];
        qyParm_listView.frame = listViewF;
        qyParm_listView.category = categoryModel.category;
        [self.scrollView addSubview:qyParm_listView];
     
        [self.qyParm_listViewArray addObject:qyParm_listView];
        
    }
    
 
    
    [self qyFunc_setQyParm_segment];
    
}


- (void)qyFunc_setQyParm_segment {
    
    NSUInteger count = self.qyParm_modelArray.count;
    
    for (NSUInteger i = 0; i < count; i++) {
        
        YZEEggRankCategoryModel *categoryModel = self.qyParm_modelArray[i];

        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kThemeColor forState:UIControlStateSelected];
        [titleButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelRegularFont(14);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [self.titleView addSubview:titleButton];
        [titleButton setTitle:categoryModel.title forState:UIControlStateNormal];
        
        CGFloat titleButtonW = self.titleView.width * 0.5;
        CGFloat titleButtonX = i * titleButtonW;
        CGFloat titleButtonY = 0;
        CGFloat titleButtonH = self.titleView.height - titleButtonY * 2;
        titleButton.frame = CGRectMake(titleButtonX, titleButtonY, titleButtonW, titleButtonH);
        
        [self.qyParm_buttonArray addObject:titleButton];
    }
    
    UIButton *firstTitleButton = self.qyParm_buttonArray.firstObject;
    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kThemeColor;
    qyParm_indicatorView.height = kScaleWidth(3);
    qyParm_indicatorView.top = self.titleView.height - qyParm_indicatorView.height -  kScaleWidth(1);
    qyParm_indicatorView.width = kScaleWidth(11);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    qyParm_indicatorView.layer.cornerRadius = kScaleWidth(1.5);
    [self.titleView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    
    [self titleClick:firstTitleButton];
    
}

- (void)titleClick:(UIButton *)sender {
    if (sender == self.selectedButton) {
        
        return;
    }
    self.selectedButton.selected = NO;
    sender.selected = YES;
    self.selectedButton = sender;
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = (sender.tag) * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
    
   
    
}

- (void)hn_addChildVcView {
}


- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    
    [self hn_addChildVcView];
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    
    NSUInteger index = scrollView.contentOffset.x / scrollView.width;
    UIButton *titleButton = self.qyParm_buttonArray[index];
    [self titleClick:titleButton];
    
    [self hn_addChildVcView];
}




- (void)qyFunc_startAnimation {
    
    if (self.needFlutterArray.count <= 0) {
        [self.needFlutterArray addObjectsFromArray:self.qyParm_totalFlutterArray];
    }

    [self qyFunc_startFlutter];
}

- (void)qyFunc_startFlutter {
    
    YZEEggRankFlutterModel *first = self.needFlutterArray.firstObject;
    
    [self.needFlutterArray removeObject:first];
    
    
    CGFloat flutterX = 0;
    CGFloat flutterY = 0;
    CGFloat flutterW = self.qyParm_flutterView.width - flutterX * 2;
    CGFloat flutterH = self.qyParm_flutterView.height;
    CGRect flutterF = CGRectMake(flutterX, flutterY, flutterW, flutterH);
    
    YZEEggRankFlutterView *flutter = [[YZEEggRankFlutterView alloc] init];
    flutter.frame = flutterF;
    [flutter qyFunc_setViewDataWithModel:first];
    [self.qyParm_flutterView addSubview:flutter];
    
    flutter.left = self.qyParm_flutterView.right;
    
    [UIView animateWithDuration:1 animations:^{
        
        flutter.left = 0;
        
    } completion:^(BOOL finished) {
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            [self qyFunc_startAnimation];
            
            [UIView animateWithDuration:1 animations:^{
                flutter.right = 0;
            } completion:^(BOOL finished) {
                [flutter removeFromSuperview];
            }];
            
        });
        
    }];
    
}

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

- (NSArray *)qyParm_modelArray {
    
    if (!_qyParm_modelArray) {
        
        YZEEggRankCategoryModel *day = [YZEEggRankCategoryModel qyFunc_modelWithCategory:@"day" title:@"日榜"];
        
        YZEEggRankCategoryModel *week = [YZEEggRankCategoryModel qyFunc_modelWithCategory:@"week" title:@"周榜"];
     
        return @[day, week];
    }
    return _qyParm_modelArray;
}

- (NSMutableArray *)qyParm_listViewArray {
    
    if (!_qyParm_listViewArray) {
        _qyParm_listViewArray = [NSMutableArray array];
    }
    return _qyParm_listViewArray;
}

- (NSMutableArray *)qyParm_buttonArray {
    
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}

- (NSMutableArray *)needFlutterArray {
    if (!_needFlutterArray) {
        _needFlutterArray = [NSMutableArray array];
    }
    return _needFlutterArray;
}

- (NSMutableArray *)qyParm_totalFlutterArray {
    if (!_qyParm_totalFlutterArray) {
        _qyParm_totalFlutterArray = [NSMutableArray array];
    }
    return _qyParm_totalFlutterArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
   
    
  
    
    
    
    
   
  
    
}

@end
