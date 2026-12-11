



#define ROW_HEIGHT   kScaleWidth(44)

#import "QYCLA_CZHPopView.h"

@interface CZHPopCell : UITableViewCell

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) CZHPopItem *item;

@end
static NSString * const reuseId = @"CZHPopCell";
@implementation CZHPopCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    CZHPopCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[CZHPopCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self eiliao_setUpCell];
    }
    return self;
}

- (void)eiliao_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
}

- (void)czh_setCellDataWithItem:(CZHPopItem *)item {
    self.item = item;
    
    if (item.imageName.isNotBlank) {
        self.iconImageView.hidden = NO;
        self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:item.imageName];
        self.titleLabel.textAlignment = NSTextAlignmentLeft;
    } else {
        self.iconImageView.hidden = YES;
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    
    self.titleLabel.text = item.title;
    
    self.titleLabel.textColor = item.titleColor;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.width;
    CGFloat titleLabelH = self.height;
    
    
    if (self.item.imageName.isNotBlank) {
        
        CGFloat iconImageViewW = kScaleWidth(15);
        CGFloat iconImageViewH = kScaleWidth(15);
        CGFloat iconImageViewX = kScaleWidth(5);
        CGFloat iconImageViewY = (self.height - iconImageViewH) * 0.5;
        self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
        
        titleLabelX = kScaleWidth(25);
        titleLabelW = self.width - titleLabelX;
        
    }
    
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    
}

@end


@implementation CZHPopItem


+ (instancetype)czh_itemWithImageName:(NSString *)imageName title:(NSString *)title titleColor:(UIColor *)titleColor qyParm_clickHandler:(void (^)(CZHPopItem * _Nonnull))qyParm_clickHandler{
    
    return [[CZHPopItem alloc] initWithImageName:imageName title:title titleColor:titleColor qyParm_clickHandler:qyParm_clickHandler];
    
}



- (instancetype)initWithImageName:(NSString *)imageName title:(NSString *)title titleColor:(UIColor *)titleColor qyParm_clickHandler:(void (^)(CZHPopItem *item))qyParm_clickHandler {
    
    if (self = [super init]) {
        self.imageName = imageName;
        self.title = title;
        self.titleColor = titleColor;
        self.qyParm_clickHandler = qyParm_clickHandler;
    }
    return self;
}


@end


@interface QYCLA_CZHPopView ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) CGPoint point;
@end

@implementation QYCLA_CZHPopView


+ (instancetype)czh_popUpWithPoint:(CGPoint)point qyParm_containerBackgroundColor:(UIColor *)qyParm_containerBackgroundColor {
    
    QYCLA_CZHPopView *view = [[QYCLA_CZHPopView alloc] initWithFrame:[UIScreen mainScreen].bounds point:point qyParm_containerBackgroundColor:qyParm_containerBackgroundColor];
    
    return view;
}

+ (instancetype)czh_popUpWithPoint:(CGPoint)point {
    
    return [self czh_popUpWithPoint:point qyParm_containerBackgroundColor:[UIColor whiteColor]];
    
}

- (instancetype)initWithFrame:(CGRect)frame point:(CGPoint)point qyParm_containerBackgroundColor:(UIColor *)qyParm_containerBackgroundColor {
    
    if (self = [super initWithFrame:frame]) {
        self.point = point;
        self.qyParm_containerBackgroundColor = qyParm_containerBackgroundColor;

        [self eiliao_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}



- (void)qyFunc_addGesture {
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([touch.view isDescendantOfView:self.tableView]) {
        return NO;
    }
    return YES;
}

- (void)eiliao_setUpView {
    
    UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = self.qyParm_containerBackgroundColor;
    tableView.frame = CGRectZero;
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.rowHeight = ROW_HEIGHT;
    tableView.userInteractionEnabled = YES;
    tableView.separatorColor = kLineColor;
    [self addSubview:tableView];
    self.tableView = tableView;
    tableView.layer.masksToBounds = YES;
    tableView.layer.cornerRadius = kScaleWidth(4);
    tableView.layer.borderWidth = 0.5;
    tableView.layer.borderColor = kLineColor.CGColor;
    
    
}

- (void)czh_addItemWithImageName:(NSString *)imageName title:(NSString *)title titleColor:(UIColor *)titleColor qyParm_clickHandler:(void (^)(CZHPopItem *item))qyParm_clickHandler {
    CZHPopItem *item = [CZHPopItem czh_itemWithImageName:imageName title:title titleColor:titleColor qyParm_clickHandler:qyParm_clickHandler];
    
    [self.dataSourceArray addObject:item];
    
    [self.tableView reloadData];
}

- (void)czh_addItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_clickHandler:(void (^)(CZHPopItem * _Nonnull))qyParm_clickHandler {
    
    [self czh_addItemWithImageName:imageName title:title titleColor:kTitleColor222 qyParm_clickHandler:qyParm_clickHandler];
    
}


- (void)qyFunc_showView {
    
    CGFloat tableViewW = kScaleWidth(80);
    CGFloat tableViewX = self.point.x;
    CGFloat tableViewY = self.point.y;
    CGFloat tableViewH = 0;
    self.tableView.frame = CGRectMake(tableViewX, tableViewY, tableViewW, tableViewH);

    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    CGFloat height = self.dataSourceArray.count * ROW_HEIGHT;
    
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect tableViewF = self.tableView.frame;
        tableViewF.origin.y = self.point.y;
        tableViewF.size.height = height;
        
        self.tableView.frame = tableViewF;
        
    }];
}

- (void)qyParm_hideView {
    
    CGFloat height = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect tableViewF = self.tableView.frame;
        tableViewF.origin.y = self.point.y;
        tableViewF.size.height = height;
        self.tableView.frame = tableViewF;
        

    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    CZHPopCell *cell = [CZHPopCell qyFunc_cellWithTableView:tableView];
    
    CZHPopItem *item = self.dataSourceArray[indexPath.row];
    
    [cell czh_setCellDataWithItem:item];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    CZHPopItem *item = self.dataSourceArray[indexPath.row];
    
    [self qyParm_hideView];
    
    if (item.qyParm_clickHandler) {
        item.qyParm_clickHandler(item);
    }
    
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    if ([cell respondsToSelector:@selector(setLayoutMargins:)]) {    
        [cell setLayoutMargins:UIEdgeInsetsZero];
    }
    if ([cell respondsToSelector:@selector(setSeparatorInset:)]){
        [cell setSeparatorInset:UIEdgeInsetsZero];
    }
    
    
}

-(void)setQyParm_containerBackgroundColor:(UIColor *)qyParm_containerBackgroundColor {
    
    _qyParm_containerBackgroundColor = qyParm_containerBackgroundColor;
    
    self.tableView.backgroundColor = qyParm_containerBackgroundColor;
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
