
#import "QYCLA_GXCardView.h"

#define SCREEN_WIDTH [UIScreen mainScreen].bounds.size.width
#define SCREEN_HEIGHT [UIScreen mainScreen].bounds.size.height

#define GX_SNAPSHOTVIEW_TAG           999
#define GX_DEGREES_TO_RADIANS(angle)  (angle / 180.0 * M_PI)

static CGFloat const GX_DefaultDuration    = 0.5f;
static CGFloat const GX_SpringDuration     = 0.5f;
static CGFloat const GX_SpringWithDamping  = 0.5f;
static CGFloat const GX_SpringVelocity     = 0.8f;

@class GXCardViewCell;
@protocol GXCardViewCellDelagate <NSObject>
@optional
- (void)cardViewCellDidRemoveFromSuperView:(GXCardViewCell *)cell withDirection:(GXCardCellSwipeDirection)direction;
- (void)cardViewCellDidMoveFromSuperView:(GXCardViewCell*)cell forMovePoint:(CGPoint)point;
@end

@interface GXCardViewCell()
@property (nonatomic, strong) IBOutlet UIView *contentView;
@property (nonatomic, assign) CGFloat maxAngle;
@property (nonatomic, assign) CGFloat maxRemoveDistance;
@property (nonatomic, assign) CGPoint qyParm_currentPoint;
@property (nonatomic,   weak) id<GXCardViewCellDelagate> cell_delegate;



- (void)addCellSnapshotView;
- (void)removeCellSnapshotView;

@end

@implementation GXCardViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    [self setupView];
}

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    self = [super init];
    if (self) {
        self.reuseIdentifier = reuseIdentifier;
        [self setupView];
    }
    return self;
}

- (void)addCellSnapshotView {
    [self removeCellSnapshotView];
    [self setNeedsLayout];
    [self layoutIfNeeded];
    UIView *snapshotView = [self snapshotViewAfterScreenUpdates:YES];
    snapshotView.tag = GX_SNAPSHOTVIEW_TAG;
    snapshotView.autoresizingMask = UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
    [self addSubview:snapshotView];
    [self bringSubviewToFront:snapshotView];
}

- (void)removeCellSnapshotView {
    UIView *snapshotView = [self viewWithTag:GX_SNAPSHOTVIEW_TAG];
    if (snapshotView) {
        [snapshotView removeFromSuperview];
    }
}

- (void)setupView {
    if (!_contentView) {
        _contentView = [[UIView alloc] initWithFrame:self.bounds];
        _contentView.autoresizingMask = UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
        [self addSubview:_contentView];
    }
    self.contentView.clipsToBounds = YES;
    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(panGestureRecognizer:)];
    [self addGestureRecognizer:pan];
}

- (void)panGestureRecognizer:(UIPanGestureRecognizer*)pan {
    switch (pan.state) {
        case UIGestureRecognizerStateBegan:
            self.qyParm_currentPoint = CGPointZero;
            break;
        case UIGestureRecognizerStateChanged: {
            CGPoint movePoint = [pan translationInView:pan.view];
            self.qyParm_currentPoint = CGPointMake(self.qyParm_currentPoint.x + movePoint.x , self.qyParm_currentPoint.y + movePoint.y);
            
            CGFloat moveScale = self.qyParm_currentPoint.x / self.maxRemoveDistance;
            if (ABS(moveScale) > 1.0) {
                moveScale = (moveScale > 0) ? 1.0 : -1.0;
            }
            CGFloat angle = GX_DEGREES_TO_RADIANS(self.maxAngle) * moveScale;
            CGAffineTransform transRotation = CGAffineTransformMakeRotation(angle);
            self.transform = CGAffineTransformTranslate(transRotation, self.qyParm_currentPoint.x, self.qyParm_currentPoint.y);
            
            if (self.cell_delegate && [self.cell_delegate respondsToSelector:@selector(cardViewCellDidMoveFromSuperView:forMovePoint:)]) {
                [self.cell_delegate cardViewCellDidMoveFromSuperView:self forMovePoint:self.qyParm_currentPoint];
            }
            [pan setTranslation:CGPointZero inView:pan.view];
        }
            break;
        case UIGestureRecognizerStateEnded:
            [self didPanStateEnded];
            break;
        case UIGestureRecognizerStateCancelled:
        case UIGestureRecognizerStateFailed:
            [self restoreCellLocation];
            break;
        default:
            break;
    }
}

- (void)didPanStateEnded {
    if (self.qyParm_currentPoint.x > self.maxRemoveDistance) {
        __block UIView *snapshotView = [self snapshotViewAfterScreenUpdates:NO];
        snapshotView.transform = self.transform;
        [self.superview.superview addSubview:snapshotView];
        [self didCellRemoveFromSuperviewWithDirection:GXCardCellSwipeDirectionRight];
        
        CGFloat endCenterX = SCREEN_WIDTH/2 + self.frame.size.width * 1.5;
        [UIView animateWithDuration:GX_DefaultDuration animations:^{
            CGPoint center = self.center;
            center.x = endCenterX;
            snapshotView.center = center;
        } completion:^(BOOL finished) {
            [snapshotView removeFromSuperview];
        }];
    }
    else if (self.qyParm_currentPoint.x < -self.maxRemoveDistance) {
        __block UIView *snapshotView = [self snapshotViewAfterScreenUpdates:NO];
        snapshotView.transform = self.transform;
        [self.superview.superview addSubview:snapshotView];
        [self didCellRemoveFromSuperviewWithDirection:GXCardCellSwipeDirectionLeft];
        
        CGFloat endCenterX = -(SCREEN_WIDTH/2 + self.frame.size.width);
        [UIView animateWithDuration:GX_DefaultDuration animations:^{
            CGPoint center = self.center;
            center.x = endCenterX;
            snapshotView.center = center;
        } completion:^(BOOL finished) {
            [snapshotView removeFromSuperview];
        }];
    }
    else {
        [self restoreCellLocation];
    }
}

- (void)restoreCellLocation {
    [UIView animateWithDuration:GX_SpringDuration delay:0
         usingSpringWithDamping:GX_SpringWithDamping
          initialSpringVelocity:GX_SpringVelocity
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
                         self.transform = CGAffineTransformIdentity;
                     } completion:NULL];
}

- (void)didCellRemoveFromSuperviewWithDirection:(GXCardCellSwipeDirection)direction {
    self.transform = CGAffineTransformIdentity;
    [self removeFromSuperview];
    if ([self.cell_delegate respondsToSelector:@selector(cardViewCellDidRemoveFromSuperView:withDirection:)]) {
        [self.cell_delegate cardViewCellDidRemoveFromSuperView:self withDirection:direction];
    }
}

- (void)removeFromSuperviewSwipe:(GXCardCellSwipeDirection)direction {
    switch (direction) {
        case GXCardCellSwipeDirectionLeft: {
            [self removeFromSuperviewLeft];
        }
            break;
        case GXCardCellSwipeDirectionRight: {
            [self removeFromSuperviewRight];
        }
            break;
        default:
            break;
    }
}

- (void)removeFromSuperviewLeft {
    __block UIView *snapshotView = [self snapshotViewAfterScreenUpdates:NO];
    [self.superview.superview addSubview:snapshotView];
    [self didCellRemoveFromSuperviewWithDirection:GXCardCellSwipeDirectionLeft];
    
    CGAffineTransform transRotation = CGAffineTransformMakeRotation(-GX_DEGREES_TO_RADIANS(self.maxAngle));
    CGAffineTransform transform = CGAffineTransformTranslate(transRotation, 0, self.frame.size.height/4.0);
    CGFloat endCenterX = -(SCREEN_WIDTH/2 + self.frame.size.width);
    [UIView animateWithDuration:GX_DefaultDuration animations:^{
        CGPoint center = self.center;
        center.x = endCenterX;
        snapshotView.center = center;
        snapshotView.transform = transform;
    } completion:^(BOOL finished) {
        [snapshotView removeFromSuperview];
    }];
}

- (void)removeFromSuperviewRight {
    __block UIView *snapshotView = [self snapshotViewAfterScreenUpdates:NO];
    snapshotView.frame = self.frame;
    [self.superview.superview addSubview:snapshotView];
    [self didCellRemoveFromSuperviewWithDirection:GXCardCellSwipeDirectionRight];
    
    CGAffineTransform transRotation = CGAffineTransformMakeRotation(GX_DEGREES_TO_RADIANS(self.maxAngle));
    CGAffineTransform transform = CGAffineTransformTranslate(transRotation, 0, self.frame.size.height/4.0);
    CGFloat endCenterX = SCREEN_WIDTH/2 + self.frame.size.width * 1.5;
    [UIView animateWithDuration:GX_DefaultDuration animations:^{
        CGPoint center = self.center;
        center.x = endCenterX;
        snapshotView.center = center;
        snapshotView.transform = transform;
    } completion:^(BOOL finished) {
        [snapshotView removeFromSuperview];
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.contentView.frame = self.bounds;
    
    kLog(@"--%@", NSStringFromCGRect(self.bounds));
    
}

@end


@interface QYCLA_GXCardView()<GXCardViewCellDelagate>



@property (nonatomic, strong) UIView *containerView;



@property (nonatomic, strong) UINib *qyParm_nib;
@property (nonatomic,   copy) Class cellClass;
@property (nonatomic,   copy) NSString *identifier;



@property (nonatomic, assign) NSInteger currentIndex;



@property (nonatomic, strong) NSArray<__kindof GXCardViewCell *> *visibleCells;



@property (nonatomic, strong) NSMutableArray<__kindof GXCardViewCell *> *qyParm_reusableCells;
@property (nonatomic, assign) BOOL qyParm_isGesture;

@end

@implementation QYCLA_GXCardView

- (void)awakeFromNib {
    [super awakeFromNib];
    [self configCardView];
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self configCardView];
    }
    return self;
}

- (void)configCardView {
    _qyParm_visibleCount      = 3;
    _lineSpacing       = 10.0;
    _qyParm_interitemSpacing  = 10.0;
    _maxAngle          = 15;
    _maxRemoveDistance = SCREEN_WIDTH / 4.0;
    _qyParm_reusableCells     = [NSMutableArray array];
}

- (UIView *)containerView {
    if (!_containerView) {
        _containerView = [[UIView alloc] initWithFrame:self.bounds];
        _containerView.autoresizingMask = UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
        [self addSubview:_containerView];
    }
    return _containerView;
}

- (void)reloadData {
    [self reloadDataAnimated:NO];
}

- (void)reloadDataAnimated:(BOOL)animated {
    self.currentIndex = 0;
    [self.qyParm_reusableCells removeAllObjects];
    [self.containerView.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    
    NSInteger maxCount = [self.dataSource numberOfCountInCardView:self];
    NSInteger showNumber = MIN(maxCount, self.qyParm_visibleCount);
    for (int i = 0; i < showNumber; i++) {
        [self createCardViewCellWithIndex:i];
    }
    [self updateLayoutVisibleCellsWithAnimated:animated];
}




- (void)createCardViewCellWithIndex:(NSInteger)index {
    GXCardViewCell *cell = [self.dataSource qyFunc_cardView:self cellForRowAtIndex:index];
    cell.autoresizingMask = UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
    cell.maxRemoveDistance = self.maxRemoveDistance;
    cell.maxAngle = self.maxAngle;
    cell.cell_delegate = self;
    cell.userInteractionEnabled = NO;
    NSInteger showCount = self.qyParm_visibleCount - 1;
    CGFloat width = self.frame.size.width;
    CGFloat height = self.frame.size.height - (showCount * self.qyParm_interitemSpacing);
    cell.frame = CGRectMake(0, self.frame.size.height - height, width, height);
    [self.containerView insertSubview:cell atIndex:0];
    [self.containerView layoutIfNeeded];
    self.currentIndex = index;
    
    CGFloat minWidth = self.frame.size.width - 2 * self.lineSpacing * showCount;
    CGFloat minHeight = self.frame.size.height - 2 * self.qyParm_interitemSpacing * showCount;
    CGFloat minWScale = minWidth / self.frame.size.width;
    CGFloat minHScale = minHeight / self.frame.size.height;
    CGFloat qyParm_yOffset = (self.qyParm_interitemSpacing / minHScale) * 2 *showCount;
    CGAffineTransform scaleTransform = CGAffineTransformMakeScale(minWScale, minHScale);
    CGAffineTransform transform = CGAffineTransformTranslate(scaleTransform, 0, -qyParm_yOffset);
    cell.transform = transform;
}




- (void)updateLayoutVisibleCellsWithAnimated:(BOOL)animated {
    NSInteger showCount = self.qyParm_visibleCount - 1;
    CGFloat minWidth = self.frame.size.width - 2 * self.lineSpacing * showCount;
    CGFloat minHeight = self.frame.size.height - 2 * self.qyParm_interitemSpacing * showCount;
    CGFloat minWScale = minWidth / self.frame.size.width;
    CGFloat minHScale = minHeight / self.frame.size.height;
    CGFloat itemWScale = (1.0 - minWScale) / showCount;
    CGFloat itemHScale = (1.0 - minHScale) / showCount;
    NSInteger count = self.visibleCells.count;
    for (NSInteger i = 0; i < count; i ++) {
        NSInteger showIndex = count - i - 1;
        CGFloat wScale = 1.0 - showIndex * itemWScale;
        CGFloat hScale = 1.0 - showIndex * itemHScale;
        CGFloat y = (self.qyParm_interitemSpacing / hScale) * 2 * showIndex;
        CGAffineTransform scaleTransform = CGAffineTransformMakeScale(wScale, hScale);
        CGAffineTransform transform = CGAffineTransformTranslate(scaleTransform, 0, -y);
        GXCardViewCell *cell = self.visibleCells[i];
        BOOL isLast = (i == (count - 1));
        if (isLast) {
            cell.userInteractionEnabled = YES;
            if ([self.delegate respondsToSelector:@selector(qyFunc_cardView:didDisplayCell:forRowAtIndex:)]) {
                [self.delegate qyFunc_cardView:self didDisplayCell:cell forRowAtIndex:(self.currentIndex-i)];
            }
        }
        if (animated) {
            [self updateConstraintsCell:cell transform:transform];
        } else {
            cell.transform = transform;
        }
    }
}

- (void)updateConstraintsCell:(GXCardViewCell*)cell transform:(CGAffineTransform)transform {
    [UIView animateWithDuration:GX_DefaultDuration animations:^{
        cell.transform = transform;
    } completion:NULL];
}




- (NSInteger)qyParm_currentFirstIndex {
    return self.currentIndex - self.visibleCells.count + 1;
}




- (NSInteger)visibleIndexAtIndex:(NSInteger)index {
    NSInteger visibleIndex = index - self.qyParm_currentFirstIndex;
    return visibleIndex;
}




- (NSArray<GXCardViewCell *> *)visibleCells {
    return self.containerView.subviews;
}




- (void)registerNib:(nullable UINib *)qyParm_nib forCellReuseIdentifier:(NSString *)identifier {
    self.qyParm_nib = qyParm_nib;
    self.identifier = identifier;
}

- (void)registerClass:(nullable Class)cellClass forCellReuseIdentifier:(NSString *)identifier {
    self.cellClass = cellClass;
    self.identifier = identifier;
}




- (__kindof GXCardViewCell *)dequeueReusableCellWithIdentifier:(NSString *)identifier {
    for (GXCardViewCell *cell in self.qyParm_reusableCells) {
        if ([cell.reuseIdentifier isEqualToString:identifier]) {
            [self.qyParm_reusableCells removeObject:cell];
            
            return cell;
        }
    }
    if (self.qyParm_nib) {
        GXCardViewCell *cell = [[self.qyParm_nib instantiateWithOwner:nil options:nil] lastObject];
        cell.reuseIdentifier = identifier;
        
        return cell;
    } else if (self.cellClass) { 
        GXCardViewCell *cell = [[self.cellClass alloc] initWithReuseIdentifier:identifier];
        cell.reuseIdentifier = identifier;
        
        return cell;
    }
    return nil;
}




- (nullable __kindof GXCardViewCell *)cellForRowAtIndex:(NSInteger)index {
    NSInteger visibleIndex = [self visibleIndexAtIndex:index];
    GXCardViewCell *cell = [self.visibleCells objectAtIndex:visibleIndex];
    
    return cell;
}




- (NSInteger)indexForCell:(GXCardViewCell *)cell {
    NSInteger visibleIndex = [self.visibleCells indexOfObject:cell];
    
    return (self.currentIndex - visibleIndex);
}




- (void)removeTopCardViewFromSwipe:(GXCardCellSwipeDirection)direction {
    if(self.visibleCells.count == 0) return;
    self.qyParm_isGesture = NO;
    GXCardViewCell *topcell = [self.visibleCells lastObject];
    [topcell removeFromSuperviewSwipe:direction];
}


- (void)cardViewCellDidRemoveFromSuperView:(GXCardViewCell *)cell withDirection:(GXCardCellSwipeDirection)direction {
    [self.qyParm_reusableCells addObject:cell];
    
    if ([self.delegate respondsToSelector:@selector(qyFunc_cardView:didRemoveCell:forRowAtIndex:direction:qyParm_isGesture:)]) {
        [self.delegate qyFunc_cardView:self didRemoveCell:cell forRowAtIndex:self.qyParm_currentFirstIndex direction:direction qyParm_isGesture:self.qyParm_isGesture];
    }
    
    NSInteger count = [self.dataSource numberOfCountInCardView:self];
    if(self.visibleCells.count == 0) { 
        if ([self.delegate respondsToSelector:@selector(qyFunc_cardView:didRemoveLastCell:forRowAtIndex:)]) {
            [self.delegate qyFunc_cardView:self didRemoveLastCell:cell forRowAtIndex:self.currentIndex];
        }
        return;
    }
    
    
    if (self.currentIndex < count - 1) {
        [self createCardViewCellWithIndex:(self.currentIndex + 1)];
    }
    [self updateLayoutVisibleCellsWithAnimated:YES];
}

- (void)cardViewCellDidMoveFromSuperView:(GXCardViewCell *)cell forMovePoint:(CGPoint)point {
    self.qyParm_isGesture = YES;
    if ([self.delegate respondsToSelector:@selector(qyFunc_cardView:didMoveCell:forMovePoint:direction:)]) {
        if (cell.qyParm_currentPoint.x > cell.maxRemoveDistance) {
            [self.delegate qyFunc_cardView:self didMoveCell:cell forMovePoint:point direction:GXCardCellSwipeDirectionRight];
        }
        else if (cell.qyParm_currentPoint.x < -cell.maxRemoveDistance) {
            [self.delegate qyFunc_cardView:self didMoveCell:cell forMovePoint:point direction:GXCardCellSwipeDirectionLeft];
        }
        else {
             [self.delegate qyFunc_cardView:self didMoveCell:cell forMovePoint:point direction:GXCardCellSwipeDirectionNone];
        }
    }
}

@end


