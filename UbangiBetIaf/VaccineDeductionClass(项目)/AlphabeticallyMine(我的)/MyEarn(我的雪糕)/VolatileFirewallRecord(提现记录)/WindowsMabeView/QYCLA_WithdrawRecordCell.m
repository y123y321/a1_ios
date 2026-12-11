
#import "QYCLA_WithdrawRecordCell.h"
#import "QYCLA_WithdrawRecordModel.h"
#import "QYCLA_WithdrawRecordLayout.h"

@interface YZEWithdrawRecordTableViewCell : UITableViewCell

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_subtitleLabel;
@property (nonatomic, strong) YZEWithdrawRecordTableViewModel *model;
@end
static NSString * const qyParm_reuseListId = @"YZEWithdrawRecordTableViewCell";
@implementation YZEWithdrawRecordTableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEWithdrawRecordTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:qyParm_reuseListId];
    
    if (!cell) {
        cell = [[YZEWithdrawRecordTableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:qyParm_reuseListId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        self.backgroundColor = [UIColor clearColor];
        
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor999;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_subtitleLabel = [[UILabel alloc] init];
    qyParm_subtitleLabel.numberOfLines = 0;
    qyParm_subtitleLabel.font = kGlobelRegularFont(14);
    qyParm_subtitleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_subtitleLabel];
    self.qyParm_subtitleLabel = qyParm_subtitleLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(YZEWithdrawRecordTableViewModel *)model {
    
    self.model = model;
    
    self.titleLabel.text = model.title;
    self.qyParm_subtitleLabel.text = model.subtitle;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGSize qyParm_titleSize = self.model.qyParm_titleSizeValue.CGSizeValue;
    
    CGFloat titleLabelX = kMargin16;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = kScaleWidth(84);
    CGFloat titleLabelH = qyParm_titleSize.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGSize subtitleSize = self.model.qyParm_subTitleSizeValue.CGSizeValue;
    
    CGFloat subtitleLabelX = kScaleWidth(100);
    CGFloat subtitleLabelY = 0;
    CGFloat subtitleLabelW = subtitleSize.width;
    CGFloat subtitleLabelH = subtitleSize.height;
    self.qyParm_subtitleLabel.frame = CGRectMake(subtitleLabelX, subtitleLabelY, subtitleLabelW, subtitleLabelH);
    
}

@end

@interface QYCLA_WithdrawRecordCell ()<UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_moneyLabel;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) QYCLA_WithdrawRecordLayout *layout;

@end

static NSString * const reuseId = @"QYCLA_WithdrawRecordCell";
@implementation QYCLA_WithdrawRecordCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_WithdrawRecordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_WithdrawRecordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
 
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        self.backgroundColor = [UIColor clearColor];
        
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.textColor = kTitleColor999;
    titleLabel.text = @"提现金额";
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UILabel *qyParm_moneyLabel = [[UILabel alloc] init];
    qyParm_moneyLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_moneyLabel.font = kGlobelRegularFont(22);
    qyParm_moneyLabel.textColor = kTitleColor222;
    [containerView addSubview:qyParm_moneyLabel];
    self.qyParm_moneyLabel = qyParm_moneyLabel;
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.scrollEnabled = NO;
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.dataSource = self;
    tableView.delegate = self;
    [containerView addSubview:tableView];
    self.tableView = tableView;
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_WithdrawRecordLayout *)layout {
    self.layout = layout;
    
    self.qyParm_moneyLabel.text = [NSString stringWithFormat:@"¥ %@", layout.qyParm_recordModel.money];
    
    [self.tableView reloadData];
 
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.layout.tableViewArray.count;
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEWithdrawRecordTableViewCell *cell = [YZEWithdrawRecordTableViewCell qyFunc_cellWithTableView:tableView];
    
    YZEWithdrawRecordTableViewModel *model = self.layout.tableViewArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEWithdrawRecordTableViewModel *model = self.layout.tableViewArray[indexPath.row];
    
    
    return model.cellHeight;
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.containerView.frame = self.layout.qyParm_containerLayout;
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(3)];
    
    self.titleLabel.frame = self.layout.qyParm_titleLayout;
    
    self.qyParm_moneyLabel.frame = self.layout.qyParm_moneyLayout;
    
    self.tableView.frame = self.layout.tableViewLayout;
    
  
}

@end
