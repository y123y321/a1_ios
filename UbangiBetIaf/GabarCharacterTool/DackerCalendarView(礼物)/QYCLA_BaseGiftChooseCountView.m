
#define ROW_HEIGHT   kScaleWidth(33)

#import "QYCLA_BaseGiftChooseCountView.h"



@implementation YZEBaseGiftChooseCountModel

+ (instancetype)qyFunc_modelWithCount:(NSString *)count title:(NSString *)title index:(NSInteger)index {
    
    YZEBaseGiftChooseCountModel *model = [[YZEBaseGiftChooseCountModel alloc] init];
    model.count = count;
    model.title = title;
    model.index = index;
    return model;
}

@end


@interface YZEBaseGiftChooseCountCell : UITableViewCell

@property (nonatomic, weak) UILabel *qyParm_countLabel;
@property (nonatomic, weak) UILabel *titleLabel;

@end
static NSString * const reuseId = @"YZEBaseGiftChooseCountCell";
@implementation YZEBaseGiftChooseCountCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEBaseGiftChooseCountCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEBaseGiftChooseCountCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = [UIColor clearColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.font = kGlobelMediumFont(12);
    [self.contentView addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelMediumFont(12);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
}


- (void)qyFunc_setCellDataWithModel:(YZEBaseGiftChooseCountModel *)model {
    
    self.qyParm_countLabel.text = model.count;
    self.titleLabel.text = model.title;
    
    if (model.isSelect == YES) {
        self.qyParm_countLabel.textColor = kWhiteColor;
        self.titleLabel.textColor = kWhiteColor;
    } else {
        self.qyParm_countLabel.textColor = kTitleColor999;
        self.titleLabel.textColor = kTitleColor999;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat countLabelX = kScaleWidth(8);
    CGFloat countLabelY = 0;
    CGFloat countLabelW = kScaleWidth(33);
    CGFloat countLabelH = self.height - countLabelY * 2;
    self.qyParm_countLabel.frame = CGRectMake(countLabelX, countLabelY, countLabelW, countLabelH);
 
    CGFloat titleLabelX = kScaleWidth(51);
    CGFloat titleLabelY = countLabelY;
    CGFloat titleLabelW = self.width - titleLabelX;
    CGFloat titleLabelH = countLabelH;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
}

@end


@interface QYCLA_BaseGiftChooseCountView ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, assign) CGPoint point;
@end

@implementation QYCLA_BaseGiftChooseCountView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.hidden = YES;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}


- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {

    if ([touch.view isDescendantOfView:self.tableView]) {
        return NO;
    }
    return YES;
}

- (void)qyFunc_setUpView {
    
    
    CGFloat tableViewW = kScaleWidth(110);
    CGFloat tableViewH = self.dataSourceArray.count * ROW_HEIGHT + kScaleWidth(12);
    CGFloat tableViewX = self.width - tableViewW - kScaleWidth(72.5);
    CGFloat tableViewY = self.height - kScaleWidth(54) - kSafeAreaBottomHeight - tableViewH;
    CGRect tableViewF = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor blackColor];
    tableView.frame = tableViewF;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = ROW_HEIGHT;
    tableView.contentInset = UIEdgeInsetsMake(kScaleWidth(6), 0, kScaleWidth(6), 0);
    tableView.userInteractionEnabled = YES;
    [self addSubview:tableView];
    self.tableView = tableView;
    tableView.layer.masksToBounds = YES;
    tableView.layer.cornerRadius = kScaleWidth(4);
    
   
}

- (void)qyFunc_showViewWithPoint:(CGPoint)point {
    
    self.point = point;
    
    
    CGFloat tableViewW = kScaleWidth(110);
    CGFloat tableViewX = point.x - tableViewW * 0.5;
    CGFloat tableViewY = point.y;
    CGFloat tableViewH = 0;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);
    
    self.hidden = NO;
    CGFloat height = self.dataSourceArray.count * ROW_HEIGHT + kScaleWidth(12);
    
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect tableViewF = self.tableView.frame;
        
        tableViewF.origin.y = point.y - height;
        tableViewF.size.height = height;
        
        self.tableView.frame = tableViewF;
        
     
        
        
        
    } completion:^(BOOL finished) {
        kLog(@"---%@", NSStringFromCGRect(self.tableView.frame));
    }];
    
}

- (void)qyFunc_hideView {
    
    CGFloat height = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect tableViewF = self.tableView.frame;
        tableViewF.origin.y = self.point.y - height;
        tableViewF.size.height = height;
        self.tableView.frame = tableViewF;
        
        
    } completion:^(BOOL finished) {
        self.hidden = YES;
    }];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBaseGiftChooseCountCell *cell = [YZEBaseGiftChooseCountCell qyFunc_cellWithTableView:tableView];
    
    YZEBaseGiftChooseCountModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    for (YZEBaseGiftChooseCountModel *model in self.dataSourceArray) {
        
        model.isSelect = NO;
    }
    
    YZEBaseGiftChooseCountModel *model = self.dataSourceArray[indexPath.row];
    model.isSelect = YES;
    
    [tableView reloadData];
    
    [self qyFunc_hideView];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_chooseCountViewDidSelectRowAtIndex:)]) {
        [self.delegate qyFunc_chooseCountViewDidSelectRowAtIndex:indexPath.row];
    }
    
    [[NSUserDefaults standardUserDefaults]setObject:model.count forKey:@"gift_select_gift_number"];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
}


- (NSMutableArray<YZEBaseGiftChooseCountModel *> *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
        
        YZEBaseGiftChooseCountModel *model1 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"1" title:@"一心一意" index:0];
        model1.isSelect = YES;
        
        
        YZEBaseGiftChooseCountModel *model101 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"6" title:@"一切顺利" index:1];

        
        YZEBaseGiftChooseCountModel *model10 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"10" title:@"十全十美" index:2];
        
        YZEBaseGiftChooseCountModel *model66 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"66" title:@"事事顺意" index:3];
        
        YZEBaseGiftChooseCountModel *model99 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"99" title:@"长相厮守" index:4];
        
        YZEBaseGiftChooseCountModel *model188 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"188" title:@"要抱抱" index:5];
        
        YZEBaseGiftChooseCountModel *model520 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"520" title:@"我爱你" index:6];
        
        YZEBaseGiftChooseCountModel *model3344 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"999" title:@"天长地久" index:7];

        YZEBaseGiftChooseCountModel *model1314 = [YZEBaseGiftChooseCountModel qyFunc_modelWithCount:@"1314" title:@"一生一世" index:8];
        
        
        
        [_dataSourceArray addObjectsFromArray:@[model1314, model3344, model520, model188, model99, model66, model10, model101,model1]];
    }
    return _dataSourceArray;
}

@end
