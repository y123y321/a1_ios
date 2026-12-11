
#define ROW_HEIGHT   kScaleWidth(65)

#import "QYCLA_ZonePublishChooseView.h"

@interface YZEZonePublishChooseModel : NSObject
@property (nonatomic, copy) NSString *qyParm_iconImageName;
@property (nonatomic, copy) void (^clickHandler)(void);
@end

@implementation YZEZonePublishChooseModel

+ (instancetype)qyFunc_modelWithIconImageName:(NSString *)qyParm_iconImageName qyParm_clickHandler:(void (^)(void))qyParm_clickHandler {
    
    YZEZonePublishChooseModel *model = [[YZEZonePublishChooseModel alloc] init];
    model.qyParm_iconImageName = qyParm_iconImageName;
    model.clickHandler = qyParm_clickHandler;
    return model;
}

@end


@interface YZEZonePublishChooseCell : UITableViewCell

@property (nonatomic, weak) UIImageView *iconImageView;



@end
static NSString * const reuseId = @"YZEZonePublishChooseCell";
@implementation YZEZonePublishChooseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    YZEZonePublishChooseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[YZEZonePublishChooseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
}


- (void)qyFunc_setCellDataWithModel:(YZEZonePublishChooseModel *)model {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.qyParm_iconImageName];
  
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGRect frame = self.bounds;
    frame.size.height -= kScaleWidth(15);
    self.iconImageView.frame = frame;
}

@end

@interface QYCLA_ZonePublishChooseView ()<UIGestureRecognizerDelegate, UITableViewDataSource, UITableViewDelegate>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, assign) CGPoint point;
@property (nonatomic, strong) NSArray <YZEZonePublishChooseModel *>*dataSourceArray;
@end

@implementation QYCLA_ZonePublishChooseView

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
    
   UITableView *tableView = [[UITableView alloc] init];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.rowHeight = ROW_HEIGHT;
    tableView.bounces = NO;
    [self addSubview:tableView];
    self.tableView = tableView;
   
    kWeakObj(self);

    
    YZEZonePublishChooseModel *model2 = [YZEZonePublishChooseModel qyFunc_modelWithIconImageName:kHMD("dynamic_add_normal") qyParm_clickHandler:^{

        kStrongObj(self);
        [self qyFunc_publishNormal];
    }];
    
    self.dataSourceArray = @[model2];
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEZonePublishChooseCell *cell = [YZEZonePublishChooseCell qyFunc_cellWithTableView:tableView];
    
    YZEZonePublishChooseModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    

    [self qyFunc_hideView];
    
    YZEZonePublishChooseModel *model = self.dataSourceArray[indexPath.row];
    
    if (model.clickHandler) {
        model.clickHandler();
    }
  
}


- (void)qyFunc_publishVoice {
    
    [self qyFunc_hideView];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPublishVoice)]) {
        [self.delegate qyFunc_didTouchToPublishVoice];
    }
}

- (void)qyFunc_publishNormal {
    
    [self qyFunc_hideView];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPublishNormal)]) {
        [self.delegate qyFunc_didTouchToPublishNormal];
    }
    
}

- (void)qyFunc_showViewWithPoint:(CGPoint)point {
    
    self.point = point;

    CGFloat containerViewW = kScaleWidth(50);
    CGFloat containerViewX = point.x - containerViewW * 0.5;
    CGFloat containerViewY = point.y;
    CGFloat containerViewH = 0;
    self.tableView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    CGFloat height = ROW_HEIGHT * self.dataSourceArray.count;
    
    self.hidden = NO;
    
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect containerViewF = self.tableView.frame;
        
        containerViewF.origin.y = point.y - height;
        containerViewF.size.height = height;
        
        self.tableView.frame = containerViewF;

    } completion:^(BOOL finished) {
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_showComplete)]) {
            [self.delegate qyFunc_showComplete];
        }
        
    }];
    
}

- (void)qyFunc_hideView {
    
    CGFloat height = 0;
    [UIView animateWithDuration:0.3 animations:^{
        
        CGRect containerViewF = self.tableView.frame;
        containerViewF.origin.y = self.point.y - height;
        containerViewF.size.height = height;
        self.tableView.frame = containerViewF;
        
    } completion:^(BOOL finished) {
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_hideComplete)]) {
            [self.delegate qyFunc_hideComplete];
        }
        
        self.hidden = YES;
        
        [self removeFromSuperview];
        
        
    }];
    
}



- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
}

@end
