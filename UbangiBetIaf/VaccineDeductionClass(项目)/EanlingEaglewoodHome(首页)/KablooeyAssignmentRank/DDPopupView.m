#import "DDPopupView.h"

@interface DDPopupView () <UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, strong) NSArray<NSString *> *titles;
@property (nonatomic, weak) UIView *anchorView;
@property (nonatomic, copy) PopupSelectionHandler handler;
@property (nonatomic, strong) UIView *backgroundView;
@property (nonatomic, strong) UITableView *tableView;

@end

@implementation DDPopupView

- (instancetype)initWithTitles:(NSArray<NSString *> *)titles
                    anchorView:(UIView *)anchorView
               selectionHandler:(PopupSelectionHandler)handler {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        _titles = titles;
        _anchorView = anchorView;
        _handler = [handler copy];
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    // 背景遮罩层
    _backgroundView = [[UIView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    _backgroundView.backgroundColor = [UIColor colorWithWhite:0 alpha:0.4];
    _backgroundView.alpha = 0;
    [self addSubview:_backgroundView];
    
    // 添加点击手势
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]
                                    initWithTarget:self
                                    action:@selector(handleBackgroundTap)];
    [_backgroundView addGestureRecognizer:tap];
    
    // 表格视图
    _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    _tableView.layer.cornerRadius = 8;
    _tableView.layer.masksToBounds = YES;
    _tableView.scrollEnabled = NO;
    _tableView.delegate = self;
    _tableView.dataSource = self;
    _tableView.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:_tableView];
}

- (void)setupPositionConstraints {
    // 坐标系转换
    CGRect anchorFrame = [self.anchorView convertRect:self.anchorView.bounds toView:nil];
    
    // 计算弹窗位置
    CGFloat popupY = anchorFrame.origin.y + anchorFrame.size.height + 8;
    CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
    
    // 动态宽度计算
    CGFloat finalWidth = 88;
    
    // 水平居中修正
    CGFloat centerX = anchorFrame.origin.x + (anchorFrame.size.width / 2);
    if (centerX - finalWidth/2 < 20) {
        centerX = finalWidth/2 + 20;
    } else if (centerX + finalWidth/2 > screenWidth - 20) {
        centerX = screenWidth - finalWidth/2 - 20;
    }
    
    // 更新约束
    [NSLayoutConstraint activateConstraints:@[
        [_tableView.widthAnchor constraintEqualToConstant:finalWidth],
        [_tableView.heightAnchor constraintEqualToConstant:self.tableViewHeight],
        [_tableView.leadingAnchor constraintEqualToAnchor:_backgroundView.leadingAnchor
                                                constant:centerX - finalWidth/2],
        [_tableView.topAnchor constraintEqualToAnchor:_backgroundView.topAnchor
                                           constant:popupY]
    ]];
}

- (CGFloat)tableViewHeight {
    return self.titles.count * 44;
}

- (CGFloat)calculateMaxTextWidth {
    CGFloat maxWidth = 0;
    UIFont *font = [UIFont systemFontOfSize:17];
    for (NSString *title in self.titles) {
        CGSize size = [title sizeWithAttributes:@{NSFontAttributeName: font}];
        maxWidth = MAX(maxWidth, size.width);
    }
    return maxWidth;
}

- (void)show {
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    self.frame = window.bounds;
    [window addSubview:self];
    
    [self setupPositionConstraints];
    
    // 入场动画
    _tableView.transform = CGAffineTransformMakeScale(0.8, 0.8);
    [UIView animateWithDuration:0.3
                          delay:0
         usingSpringWithDamping:0.6
          initialSpringVelocity:0.8
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
        self.backgroundView.alpha = 1;
        self.tableView.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)dismiss {
    [UIView animateWithDuration:0.2 animations:^{
        self.backgroundView.alpha = 0;
        self.tableView.transform = CGAffineTransformMakeScale(0.9, 0.9);
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
        if (self.handler) {
            self.handler(-1);
        }
    }];
}

- (void)handleBackgroundTap {
    [self dismiss];
}

#pragma mark - TableView DataSource & Delegate
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.titles.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell"];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"cell"];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    cell.textLabel.text = self.titles[indexPath.row];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.handler) {
        self.handler(indexPath.row);
    }
    [self dismiss];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44;
}

@end
