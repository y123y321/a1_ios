
#import "QYCLA_HNZoneCell.h"
@interface QYCLA_HNZoneCell ()

@property (nonatomic, strong) QYCLA_HNZoneLayout *layout;
@property (nonatomic, strong) NSIndexPath *indexPath;
@end

static NSString *const reuseId = @"QYCLA_HNZoneCell";
@implementation QYCLA_HNZoneCell

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView {
    QYCLA_HNZoneCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNZoneCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.contentView.backgroundColor = [UIColor clearColor];
        self.backgroundColor = [UIColor clearColor];
        [self ttz_CreateCell];
    }
    return self;
}



- (void)ttz_CreateCell {
    
    MJWeakSelf;
    QYCLA_HNZoneContainerView *containerView = [[QYCLA_HNZoneContainerView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    containerView.qyParm_tagClickHandler = ^(id  _Nonnull model) {
        if (weakSelf.qyParm_tagClickHandler) {
            weakSelf.qyParm_tagClickHandler(model);
        }
    };
    self.containerView = containerView;
    
    containerView.qyParm_clickHandler = ^(QYCLA_HNZoneLayout * _Nonnull layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneContainerView * _Nonnull containerView) {
        if (weakSelf.qyParm_clickHandler) {
            weakSelf.qyParm_clickHandler(self.indexPath, self.layout, type, self);
        }
    };
    
    self.containerView.layer.borderWidth = 1;
    self.containerView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

    self.containerView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    self.containerView.layer.cornerRadius = 12;
    self.containerView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    self.containerView.layer.shadowOffset = CGSizeMake(0,0);
    self.containerView.layer.shadowOpacity = 1;
    self.containerView.layer.shadowRadius = 4;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_HNZoneLayout *)layout indexPath:(nonnull NSIndexPath *)indexPath {
    self.layout = layout;
    self.indexPath = indexPath;
    
    [self.containerView qyFunc_setViewDataWithLayout:layout];

    [self layoutSubviews];
}


- (void)qyFunc_followButtonClick {
    
    [self.containerView qyFunc_followButtonClick];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat x = kMargin16;
    CGFloat y = kMargin16;
    CGFloat w = kWidth - (x*2);
    CGFloat h = self.layout.qyParm_containerViewLayout.size.height-kMargin16;
    self.containerView.frame = CGRectMake(x, y, w, h);
    
   
    
    
}


@end
