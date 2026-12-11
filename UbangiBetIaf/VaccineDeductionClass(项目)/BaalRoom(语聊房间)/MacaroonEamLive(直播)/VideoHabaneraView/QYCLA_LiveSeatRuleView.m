
#import "QYCLA_LiveSeatRuleView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_VoiceRoomBaseModel.h"
#import "LEEAlert.h"


static NSString *const reuseId = @"YZELiveSeatRuleViewCell";

@interface YZELiveSeatRuleViewCell:UITableViewCell
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *detailLabel;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

- (void)qyFunc_setUpCell;

@end
@implementation YZELiveSeatRuleViewCell
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    YZELiveSeatRuleViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[YZELiveSeatRuleViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setUpCell];
    }
    return self;
}
- (void)qyFunc_setUpCell {
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor666;
    titleLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.textColor = kTitleColor666;
    detailLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    CGFloat tabw = kScaleWidth(244)/4;
    titleLabel.whc_CenterY(0).whc_CenterX(-tabw);
    detailLabel.whc_CenterY(0).whc_CenterX(tabw);
}


@end


@interface QYCLA_LiveSeatRuleView()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;


@end


@implementation QYCLA_LiveSeatRuleView
- (instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_img_rule"))];

    [self addSubview:qyParm_img];
    qyParm_img.whc_CenterX(0).whc_TopSpace(0);
    
    UILabel *lab = [UILabel new];
    lab.textColor = [UIColor whiteColor];
    lab.font = kGlobelRegularFont(16);
    lab.text = @"规则说明";
    [self addSubview:lab];
    lab.whc_CenterX(0).whc_CenterYToView(0, qyParm_img);

    UILabel *lab2 = [UILabel new];
    lab2.textColor = kThemeColor;
    lab2.font = kGlobelRegularFont(12);
    lab2.text = @"魅力等级不足，麦位无法使用";
    [self addSubview:lab2];
    lab2.whc_CenterX(0).whc_TopSpaceToView(10, qyParm_img);

    
    UIButton *but = [UIButton new];
    [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("navigationbar_close")] forState:UIControlStateNormal];

    [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:but];
    but.whc_RightSpace(14).whc_TopSpace(14).whc_Size(18, 18);

    
    UITableView *tab = [UITableView new];
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    tab.dataSource = self;
    tab.delegate = self;
    self.tableView = tab;
    [self addSubview:tab];
    tab.whc_Size(kScaleWidth(244), kScaleWidth(310)).whc_TopSpaceToView(8, lab2).whc_CenterX(0);
    
}
- (void)setDataArr:(NSArray *)data{
    YZELiveRoomSeatConfigModel *model  = [YZELiveRoomSeatConfigModel new];
    model.charm_level_show =  @"魅力等级";
    model.can_open_seat_number_show = @"可使用麦位数量";
    self.dataSourceArray = [@[model] mutableCopy];
    [self.dataSourceArray addObjectsFromArray:data];
    [self.tableView reloadData];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataSourceArray.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    YZELiveSeatRuleViewCell *cell = [YZELiveSeatRuleViewCell qyFunc_cellWithTableView:tableView];
    if (indexPath.row % 2 ==0) {
        cell.backgroundColor = kColor(0xEDEDED);
    }else{
        cell.backgroundColor = [UIColor whiteColor];
    }
    YZELiveRoomSeatConfigModel *mode = self.dataSourceArray[indexPath.row];
    [cell.titleLabel setText:mode.charm_level_show];
    [cell.detailLabel setText:mode.can_open_seat_number_show];

    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}



- (void)close {
    [LEEAlert closeWithCompletionBlock:^{
    }];
}


@end
