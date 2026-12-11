//  github地址：https://github.com/WellsYC/QYCLA_YCMenuView
//  简书地址：https://www.jianshu.com/u/f853cbc68abb



#define kArrowWidth          8
#define kArrowHeight         5
#define kDefaultMargin       5
#define kAnimationTime       0.25

#import "QYCLA_YCMenuView.h"

@interface UIView (YCFrame)
@property (nonatomic, assign) CGFloat x;
@property (nonatomic, assign) CGFloat y;
@property (nonatomic, assign) CGPoint origin;

@property (nonatomic, assign) CGFloat centerX;
@property (nonatomic, assign) CGFloat centerY;

@property (nonatomic, assign) CGFloat width;
@property (nonatomic, assign) CGFloat height;
@property (nonatomic, assign) CGSize  size;
@end

@implementation UIView (YCFrame)
- (CGFloat)x
{
    return self.frame.origin.x;
}
- (void)setX:(CGFloat)value
{
    CGRect frame = self.frame;
    frame.origin.x = value;
    self.frame = frame;
}
- (CGFloat)y
{
    return self.frame.origin.y;
}
- (void)setY:(CGFloat)value
{
    CGRect frame = self.frame;
    frame.origin.y = value;
    self.frame = frame;
}
- (CGPoint)origin
{
    return self.frame.origin;
}
- (void)setOrigin:(CGPoint)origin
{
    CGRect frame = self.frame;
    frame.origin = origin;
    self.frame = frame;
}
- (CGFloat)centerX
{
    return self.center.x;
}
- (void)setCenterX:(CGFloat)centerX
{
    CGPoint center = self.center;
    center.x = centerX;
    self.center = center;
}
- (CGFloat)centerY
{
    return self.center.y;
}
- (void)setCenterY:(CGFloat)centerY
{
    CGPoint center = self.center;
    center.y = centerY;
    self.center = center;
}
- (CGFloat)width
{
    return self.frame.size.width;
}
- (void)setWidth:(CGFloat)width
{
    CGRect frame = self.frame;
    frame.size.width = width;
    self.frame = frame;
}
- (CGFloat)height
{
    return self.frame.size.height;
}
- (void)setHeight:(CGFloat)height
{
    CGRect frame = self.frame;
    frame.size.height = height;
    self.frame = frame;
}
- (CGSize)size
{
    return self.frame.size;
}
- (void)setSize:(CGSize)size
{
    CGRect frame = self.frame;
    frame.size = size;
    self.frame = frame;
}
@end

@interface YCMenuCell : UITableViewCell
@property (nonatomic,assign) BOOL         qyParm_isShowSeparator;
@property (nonatomic,strong) UIColor    * separatorColor;
@property (nonatomic,strong) UILabel    * titleLabel;

@end
@implementation YCMenuCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        _qyParm_isShowSeparator = NO;
        _separatorColor = [UIColor lightGrayColor];
        UILabel *lab = [UILabel new];
        lab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:lab];
        self.titleLabel = lab;
    }
    return self;
}

- (void)setSeparatorColor:(UIColor *)separatorColor{
    _separatorColor = separatorColor;
    [self setNeedsDisplay];
}
- (void)setQyParm_isShowSeparator:(BOOL)qyParm_isShowSeparator{
    _qyParm_isShowSeparator = qyParm_isShowSeparator;
    [self setNeedsDisplay];
}
- (void)drawRect:(CGRect)rect{
    if (!_qyParm_isShowSeparator)return;
    UIBezierPath *path = [UIBezierPath bezierPathWithRect:CGRectMake(0, rect.size.height - 0.5, rect.size.width, 0.5)];
    [_separatorColor setFill];
    [path fillWithBlendMode:kCGBlendModeNormal alpha:1.0f];
    [path closePath];
}
- (void)layoutSubviews{
    [super layoutSubviews];
    self.titleLabel.frame = self.bounds;
}
@end


@interface YCMenuAction()
@property (nonatomic) NSString      *title;
@property (nonatomic) UIImage       *image;
@property (copy, nonatomic)void (^handler)(YCMenuAction *);
@end
@implementation YCMenuAction
+ (instancetype)actionWithTitle:(NSString *)title image:(UIImage *)image handler:(void (^)(YCMenuAction *))handler{
    YCMenuAction *action = [[YCMenuAction alloc] initWithTitle:title image:image handler:handler];
    return action;
}
- (instancetype)initWithTitle:(NSString *)title image:(UIImage *)image handler:(void (^)(YCMenuAction *))handler{
    if (self = [super init]) {
        _title = title;
        _image = image;
        _handler = [handler copy];
    }
    return self;
}
@end


@interface QYCLA_YCMenuView()<UITableViewDelegate,UITableViewDataSource>
{
    CGPoint          _refPoint;
    UIView          *_refView;
    CGFloat          _menuWidth;
    
    CGFloat         _arrowPosition; 
    CGFloat         _topMargin;
    BOOL            _needReload; 
}
@property(nonatomic,copy) NSArray<YCMenuAction *>   *actions;
@property(nonatomic,strong)UITableView              *tableView;
@property(nonatomic,strong)UIView                   *contentView;
@property(nonatomic,strong)UIView                   *qyParm_bgView;


@end

static NSString *const menuCellID = @"YCMenuCell";
@implementation QYCLA_YCMenuView

    

- (void)setQyParm_isReverse:(BOOL)qyParm_isReverse{
    _qyParm_isReverse = qyParm_isReverse;
}

+ (instancetype)menuWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width atPoint:(CGPoint)point{
    NSAssert(width>0.0f, @"width要大于0");
    QYCLA_YCMenuView *menu = [[QYCLA_YCMenuView alloc] initWithActions:actions width:width atPoint:point];
    menu.qyParm_isReverse = true;
    return menu;
}
+ (instancetype)menuWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width relyonView:(id)view{
    NSAssert(width>0.0f, @"width要大于0");
    NSAssert([view isKindOfClass:[UIView class]]||[view isKindOfClass:[UIBarButtonItem class]], @"relyonView必须是UIView或UIBarButtonItem");
    QYCLA_YCMenuView *menu = [[QYCLA_YCMenuView alloc] initWithActions:actions width:width relyonView:view];
    menu.qyParm_isReverse = true;
    return menu;
}

- (instancetype)initWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width atPoint:(CGPoint)point{
    if (self = [super init]) {
        _actions = [actions copy];
        _refPoint = point;
        _menuWidth = width;
        [self defaultConfiguration];
        [self setupSubView];
    }
    return self;
}

- (instancetype)initWithActions:(NSArray<YCMenuAction *> *)actions width:(CGFloat)width relyonView:(id)view{
    if (self = [super init]) {
        if ([view isKindOfClass:[UIBarButtonItem class]]) {
            UIView *qyParm_bgView = [view valueForKey:kHMD("_view")];

            _refView = qyParm_bgView;
        }else{
            _refView = view;
        }
        _actions = [actions copy];
        _menuWidth = width;
        [self defaultConfiguration];
        [self setupSubView];
    }
    return self;
}

- (void)defaultConfiguration{
    self.alpha = 0.0f;
//    [self setDefaultShadow];
    
    _qyParm_cornerRaius = 3.0f;
    _separatorColor = [UIColor blackColor];
    _qyParm_menuColor = [UIColor blackColor];
    _qyParm_menuCellHeight = 44.0f;
    _maxDisplayCount = 5;
    _qyParm_isShowShadow = NO;
    _qyParm_dismissOnselected = YES;
    _qyParm_dismissOnTouchOutside = YES;
    
    _textColor = [UIColor whiteColor];
    _qyParm_textFont = [UIFont systemFontOfSize:15.0f];
    _offset = 0.0f;
}

- (void)setupSubView{
    [self calculateArrowAndFrame];
    [self setupMaskLayer];
    [self addSubview:self.contentView];
}

- (void)reloadData{
    [self.contentView removeFromSuperview];
    [self.tableView removeFromSuperview];
    self.contentView = nil;
    self.tableView = nil;
    [self setupSubView];
}

- (CGPoint)getRefPoint{
    CGRect absoluteRect = [_refView convertRect:_refView.bounds toView:kWindow];
    CGPoint refPoint;
    CGFloat qyParm_menuHeight = (_actions.count > _maxDisplayCount) ? _maxDisplayCount * _qyParm_menuCellHeight + kArrowHeight: _actions.count * _qyParm_menuCellHeight + kArrowHeight;
    if (self.qyParm_isReverse) {
        refPoint = CGPointMake(absoluteRect.origin.x + absoluteRect.size.width / 2, absoluteRect.origin.y);
    }else{
        refPoint = CGPointMake(absoluteRect.origin.x + absoluteRect.size.width / 2, absoluteRect.origin.y + absoluteRect.size.height);
    }
    return refPoint;
}

- (void)show{
    if (_needReload) [self reloadData];
    if (self.needBackView) {
        [kWindow addSubview: self.qyParm_bgView];
    }
    [kWindow addSubview: self];
    self.layer.affineTransform = CGAffineTransformMakeScale(0.1, 0.1);
    [UIView animateWithDuration: kAnimationTime animations:^{
        self.layer.affineTransform = CGAffineTransformMakeScale(1.0, 1.0);
        self.alpha = 1.0f;
        self.qyParm_bgView.alpha = 1.0f;
    }];
}

- (void)dismiss{
    if (!_qyParm_dismissOnTouchOutside) return;
    if (self.qyParm_bgView.alpha == 0) return;

    [UIView animateWithDuration: kAnimationTime animations:^{
        self.layer.affineTransform = CGAffineTransformMakeScale(0.1, 0.1);
        self.alpha = 0.0f;
        self.qyParm_bgView.alpha = 0.0f;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
        [self.qyParm_bgView removeFromSuperview];
    }];
}

- (void)setupMaskLayer{
    CAShapeLayer *layer = [self drawMaskLayer];
    self.contentView.layer.mask = layer;
}

- (void)calculateArrowAndFrame{
    if (_refView) {
        _refPoint = [self getRefPoint];
    }
    
    CGFloat originX;
    CGFloat originY;
    CGFloat width;
    CGFloat height;
    
    width = _menuWidth;
    height = (_actions.count > _maxDisplayCount) ? _maxDisplayCount * _qyParm_menuCellHeight + kArrowHeight: _actions.count * _qyParm_menuCellHeight + kArrowHeight;
    _arrowPosition = 0.5 * width - 0.5 * kArrowWidth;
    
    originX = _refPoint.x - _arrowPosition - 0.5 * kArrowWidth;
    originY = _refPoint.y;
    
    if (originX + width > kWidth - 10) {
        originX = kWidth - kDefaultMargin - width;
    }else if (originX < 10) {
        originX = kDefaultMargin;
    }
    
    if ((_refPoint.x <= originX + width - _qyParm_cornerRaius) && (_refPoint.x >= originX + _qyParm_cornerRaius)) {
        _arrowPosition = _refPoint.x - originX - 0.5 * kArrowWidth;
    }else if (_refPoint.x < originX + _qyParm_cornerRaius) {
        _arrowPosition = _qyParm_cornerRaius;
    }else {
        _arrowPosition = width - _qyParm_cornerRaius - kArrowWidth;
    }
    
    if (!_refView) {
    }
    
    CGPoint  anchorPoint;
    if (self.qyParm_isReverse) {
        originY = _refPoint.y - height;
        anchorPoint = CGPointMake(fabs(_arrowPosition) / width, 1);
        _topMargin = 0;
    }else{
        anchorPoint = CGPointMake(fabs(_arrowPosition) / width, 0);
        _topMargin = kArrowHeight;
    }
    originY += originY >= _refPoint.y ? _offset : -_offset;
    
    self.layer.anchorPoint = anchorPoint;
    self.frame = CGRectMake(originX, originY, width, height);
}

- (CAShapeLayer *)drawMaskLayer{
    CAShapeLayer *qyParm_maskLayer = [CAShapeLayer layer];
    CGFloat bottomMargin = !self.qyParm_isReverse?0 :kArrowHeight;
    
    CGPoint topRightArcCenter = CGPointMake(self.width - _qyParm_cornerRaius, _topMargin + _qyParm_cornerRaius);
    CGPoint topLeftArcCenter = CGPointMake(_qyParm_cornerRaius, _topMargin + _qyParm_cornerRaius);
    CGPoint bottomRightArcCenter = CGPointMake(self.width - _qyParm_cornerRaius, self.height - bottomMargin - _qyParm_cornerRaius);
    CGPoint bottomLeftArcCenter = CGPointMake(_qyParm_cornerRaius, self.height - bottomMargin - _qyParm_cornerRaius);
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint: CGPointMake(0, _topMargin + _qyParm_cornerRaius)];
    [path addLineToPoint: CGPointMake(0, bottomLeftArcCenter.y)];
    [path addArcWithCenter: bottomLeftArcCenter radius: _qyParm_cornerRaius startAngle: -M_PI endAngle: -M_PI-M_PI_2 clockwise: NO];
    
    if (self.qyParm_isReverse) {
        [path addLineToPoint: CGPointMake(_arrowPosition, self.height - kArrowHeight)];
        [path addLineToPoint: CGPointMake(_arrowPosition + 0.5*kArrowWidth, self.height)];
        [path addLineToPoint: CGPointMake(_arrowPosition + kArrowWidth, self.height - kArrowHeight)];
    }
    [path addLineToPoint: CGPointMake(self.width - _qyParm_cornerRaius, self.height - bottomMargin)];
    [path addArcWithCenter: bottomRightArcCenter radius: _qyParm_cornerRaius startAngle: -M_PI-M_PI_2 endAngle: -M_PI*2 clockwise: NO];
    [path addLineToPoint: CGPointMake(self.width, self.height - bottomMargin + _qyParm_cornerRaius)];
    [path addArcWithCenter: topRightArcCenter radius: _qyParm_cornerRaius startAngle: 0 endAngle: -M_PI_2 clockwise: NO];
    
    if (!self.qyParm_isReverse) {
        [path addLineToPoint: CGPointMake(_arrowPosition + kArrowWidth, _topMargin)];
        [path addLineToPoint: CGPointMake(_arrowPosition + 0.5 * kArrowWidth, 0)];
        [path addLineToPoint: CGPointMake(_arrowPosition, _topMargin)];
    }
    
    [path addLineToPoint: CGPointMake(_qyParm_cornerRaius, _topMargin)];
    [path addArcWithCenter: topLeftArcCenter radius: _qyParm_cornerRaius startAngle: -M_PI_2 endAngle: -M_PI clockwise: NO];
    [path closePath];
    
    qyParm_maskLayer.path = path.CGPath;
    return qyParm_maskLayer;
}
- (void)setDefaultShadow{
    self.layer.shadowOpacity = 0.5;
    self.layer.shadowOffset = CGSizeMake(0, 0);
    self.layer.shadowRadius = 5.0;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return _actions.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    YCMenuCell *cell = [tableView dequeueReusableCellWithIdentifier:menuCellID forIndexPath:indexPath];
    YCMenuAction *action = _actions[indexPath.row];
    cell.backgroundColor = [UIColor clearColor];
    cell.titleLabel.font = _qyParm_textFont;
    cell.titleLabel.textColor = _textColor;
    cell.separatorColor = _separatorColor;
    if (action.image) {
        NSMutableAttributedString *attr = [QYCLA_YZEGlobalTool qyFunc_markString:action.title color:_textColor font:_qyParm_textFont];
        NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
        attchment.bounds = CGRectMake(kScaleWidth(2), -kScaleWidth(1), kScaleWidth(10), kScaleWidth(10));
        attchment.image = action.image;
        NSAttributedString *attachText = [NSAttributedString attributedStringWithAttachment:attchment];
        [attr appendAttributedString:attachText];
        [cell.titleLabel setAttributedText:attr];
    } else if (action.qyParm_defaultImg) {
        
        NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:@"点击"];
        
        NSTextAttachment *attchment = [[NSTextAttachment alloc]init];
        attchment.bounds = CGRectMake(kScaleWidth(2), -kScaleWidth(1), kScaleWidth(22), kScaleWidth(22));
        attchment.image = action.qyParm_defaultImg;
        NSAttributedString *attachText = [NSAttributedString attributedStringWithAttachment:attchment];
        [baseString appendAttributedString:attachText];
        
        [baseString yy_appendString:@" 可在背包内赠送小心心给麦上主播"];
        
        [cell.titleLabel setAttributedText:baseString];
        
    } else{
        cell.titleLabel.text = action.title;
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    if (indexPath.row == _actions.count - 1) {
        cell.qyParm_isShowSeparator = NO;
    }
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    if (_qyParm_dismissOnselected) [self dismiss];
    YCMenuAction *action = _actions[indexPath.row];
    if (action.handler) {
        action.handler(action);
    }
}

- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, _topMargin, self.width, self.height - kArrowHeight) style:UITableViewStylePlain];
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.bounces = _actions.count > _maxDisplayCount? YES : NO;
        _tableView.rowHeight = _qyParm_menuCellHeight;
        _tableView.tableFooterView = [UIView new];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [_tableView registerClass:[YCMenuCell class] forCellReuseIdentifier:menuCellID];
    }
    return _tableView;
}
- (UIView *)qyParm_bgView{
    if (!_qyParm_bgView) {
        _qyParm_bgView = [[UIView alloc] initWithFrame:[UIScreen mainScreen].bounds];
        _qyParm_bgView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.1];
        _qyParm_bgView.alpha = 0.0f;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismiss)];
        [_qyParm_bgView addGestureRecognizer:tap];
    }
    return _qyParm_bgView;
}

- (UIView *)contentView{
    if (!_contentView) {
        _contentView = [[UIView alloc] initWithFrame:self.bounds];
        _contentView.backgroundColor = _qyParm_menuColor;
        _contentView.layer.masksToBounds = YES;
        [_contentView addSubview:self.tableView];
    }
    return _contentView;
}
- (void)setQyParm_cornerRaius:(CGFloat)qyParm_cornerRaius{
    if (_qyParm_cornerRaius == qyParm_cornerRaius)return;
    _qyParm_cornerRaius = qyParm_cornerRaius;
    self.contentView.layer.mask = [self drawMaskLayer];
}
- (void)setQyParm_menuColor:(UIColor *)qyParm_menuColor{
    if ([_qyParm_menuColor isEqual:qyParm_menuColor]) return;
    _qyParm_menuColor = qyParm_menuColor;
    self.contentView.backgroundColor = qyParm_menuColor;
}
- (void)setBackgroundColor:(UIColor *)backgroundColor{
    if ([_qyParm_menuColor isEqual:backgroundColor]) return;
    _qyParm_menuColor = backgroundColor;
    self.contentView.backgroundColor = _qyParm_menuColor;
}
- (void)setSeparatorColor:(UIColor *)separatorColor{
    if ([_separatorColor isEqual:separatorColor]) return;
    _separatorColor = separatorColor;
    [self.tableView reloadData];
}
- (void)setQyParm_menuCellHeight:(CGFloat)qyParm_menuCellHeight{
    if (_qyParm_menuCellHeight == qyParm_menuCellHeight)return;
    _qyParm_menuCellHeight = qyParm_menuCellHeight;
    _needReload = YES;
}
- (void)setMaxDisplayCount:(NSInteger)maxDisplayCount{
    if (_maxDisplayCount == maxDisplayCount)return;
    _maxDisplayCount = maxDisplayCount;
    _needReload = YES;
}
- (void)setQyParm_isShowShadow:(BOOL)qyParm_isShowShadow{
    if (_qyParm_isShowShadow == qyParm_isShowShadow)return;
    _qyParm_isShowShadow = qyParm_isShowShadow;
    if (!_qyParm_isShowShadow) {
        self.layer.shadowOpacity = 0.0;
        self.layer.shadowOffset = CGSizeMake(0, 0);
        self.layer.shadowRadius = 0.0;
    }else{
        [self setDefaultShadow];
    }
}
- (void)setQyParm_textFont:(UIFont *)qyParm_textFont{
    if ([_qyParm_textFont isEqual:qyParm_textFont]) return;
    _qyParm_textFont = qyParm_textFont;
    [self.tableView reloadData];
}
- (void)setTextColor:(UIColor *)textColor{
    if ([_textColor isEqual:textColor]) return;
    _textColor = textColor;
    [self.tableView reloadData];
}
- (void)setOffset:(CGFloat)offset{
    if (offset == offset) return;
    _offset = offset;
    if (offset < 0.0f) {
        offset = 0.0f;
    }
    self.y += self.y >= _refPoint.y ? offset : -offset;
}
@end
