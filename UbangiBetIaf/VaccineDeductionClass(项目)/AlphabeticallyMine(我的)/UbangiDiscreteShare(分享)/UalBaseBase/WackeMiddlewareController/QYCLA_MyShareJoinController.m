
#import "QYCLA_MyShareJoinController.h"
#import "QYCLA_GradientLabel.h"
#import "QYCLA_MyShareModel.h"

@implementation YZEMyShareJoinLayout

- (void)qyFunc_layoutWithModel:(YZEMyShareRuleModel *)model {
    self.qyParm_ruleModel = model;
    
    CGFloat indexLabelX = kScaleWidth(20);
    CGFloat indexLabelY = 0;
    CGFloat indexLabelW = kScaleWidth(22);
    CGFloat indexLabelH = kScaleWidth(22);
    _qyParm_indexLayout = CGRectMake(indexLabelX, indexLabelY, indexLabelW, indexLabelH);
    
    CGSize size = [model.content qyFunc_sizeWithFont:kGlobelMediumFont(13) maxW:kScaleWidth(276)];
    
    CGFloat detailLabelX = kScaleWidth(53);
    CGFloat detailLabelY = 0;
    CGFloat detailLabelW = size.width;
    CGFloat detailLabelH = size.height;
    _qyParm_detailLayout = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
    
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_detailLayout), CGRectGetMaxY(_qyParm_indexLayout)) + kScaleWidth(20);
}

@end

@interface YZEMyShareJoinCell : UITableViewCell

@property (nonatomic, weak) QYCLA_GradientLabel *qyParm_indexLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, strong) YZEMyShareJoinLayout *layout;
@end
static NSString * const reuseId = @"YZEMyShareJoinCell";
@implementation YZEMyShareJoinCell


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEMyShareJoinCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEMyShareJoinCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    QYCLA_GradientLabel *qyParm_indexLabel = [[QYCLA_GradientLabel alloc] init];
    qyParm_indexLabel.qyParm_gradientType = YZEGradientTypeTopToBottom;
    qyParm_indexLabel.qyParm_gradientColorArrays = @[kColor(0xFFB0E8), kColor(0xFF70D5)];
    qyParm_indexLabel.textColor = kColor(0xffffff);
    qyParm_indexLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_indexLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_indexLabel];
    self.qyParm_indexLabel = qyParm_indexLabel;
    
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.font = kGlobelRegularFont(13);
    detailLabel.numberOfLines = 0;
    detailLabel.textColor = kTitleColor666;
    [self.contentView addSubview:detailLabel];
    self.detailLabel = detailLabel;
}

- (void)qyFunc_setCellDataWithLayout:(YZEMyShareJoinLayout *)layout indexPath:(NSIndexPath *)indexPath {
    self.layout = layout;
    
    
    self.qyParm_indexLabel.text = @(indexPath.row + 1).stringValue;
    
    self.detailLabel.text = layout.qyParm_ruleModel.content;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_indexLabel.frame = self.layout.qyParm_indexLayout;
    [self.qyParm_indexLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_indexLabel.height * 0.5];
    
    self.detailLabel.frame = self.layout.qyParm_detailLayout;
}

@end

@interface QYCLA_MyShareJoinController ()<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UIImageView *qyParm_waveImageView;
@property (nonatomic, weak) UIImageView *qyParm_spreadImageView;
@property (nonatomic, weak) QYCLA_GradientLabel *titleLabel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@end

@implementation QYCLA_MyShareJoinController

- (instancetype)init {
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_spreadImageView = [[UIImageView alloc] init];
    qyParm_spreadImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_share_spread")];

    [self addSubview:qyParm_spreadImageView];
    self.qyParm_spreadImageView = qyParm_spreadImageView;
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    QYCLA_GradientLabel *titleLabel = [[QYCLA_GradientLabel alloc] init];
    titleLabel.qyParm_gradientType = YZEGradientTypeLeftToRight;
    titleLabel.qyParm_gradientColorArrays = @[kColor(0xDF70FF), kColor(0xFF8BC2)];
    titleLabel.text = @"参与方式";;
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelMediumFont(16);
    titleLabel.textColor = kColor(0xffffff);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UITableView *tableView = [[UITableView alloc] init];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [containerView addSubview:tableView];
    self.tableView = tableView;
    
    

}

- (void)qyFunc_updateViewWithArray:(NSArray<YZEMyShareJoinLayout *> *)array {
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:array];
    
    [self.tableView reloadData];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEMyShareJoinCell *cell = [YZEMyShareJoinCell qyFunc_cellWithTableView:tableView];
    
    YZEMyShareJoinLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout indexPath:indexPath];
    
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    YZEMyShareJoinLayout *layout = self.dataSourceArray[indexPath.row];
    
    return layout.cellHeight;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat spreadImageViewW = kScaleWidth(223);
    CGFloat spreadImageViewX = (self.width - spreadImageViewW) * 0.5;
    CGFloat spreadImageViewY = 0;
    CGFloat spreadImageViewH = kScaleWidth(33);
    self.qyParm_spreadImageView.frame = CGRectMake(spreadImageViewX, spreadImageViewY, spreadImageViewW, spreadImageViewH);
    
    CGFloat containerViewX = kScaleWidth(13);
    CGFloat containerViewY = kScaleWidth(14);
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = self.height - containerViewY * 0.5;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(10)];
    
    
    CGFloat titleLabelW = kScaleWidth(203);
    CGFloat titleLabelX = (self.width - titleLabelW) * 0.5;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelH = kScaleWidth(33);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    [self.titleLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    
    CGFloat tableViewX = 0;
    CGFloat tableViewY = kScaleWidth(52);
    CGFloat tableViewW = containerViewW - tableViewX * 2;
    CGFloat tableViewH = self.height - OTHER_HEIGHT;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
    
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
