
#import "QYCLA_JPGiftCollectionViewCell.h"
#import "JPGiftCellModel.h"
#import "UIImageView+WebCache.h"

@interface QYCLA_JPGiftCollectionViewCell()



@property(nonatomic,strong) UIView *qyParm_bgView;



@property(nonatomic,strong) UIImageView *qyParm_giftImageView;



@property(nonatomic,strong) UILabel *qyParm_giftNameLabel;



@property(nonatomic,strong) UILabel *qyParm_moneyLabel;



@property(nonatomic,strong) UIImageView *qyParm_moneyImage;

@end

@implementation QYCLA_JPGiftCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        [self p_SetUI];
    }
    return self;
}

- (void)p_SetUI {
    
    self.qyParm_bgView = [[UIView alloc] initWithFrame:self.bounds];
    self.qyParm_bgView.backgroundColor = [UIColor clearColor];
    [self.contentView addSubview:self.qyParm_bgView];
    
    self.qyParm_giftImageView = [[UIImageView alloc] initWithFrame:CGRectMake((self.bounds.size.width-70)*0.5, 11, 70, 55)];
    [self.contentView addSubview:self.qyParm_giftImageView];
    
    self.qyParm_giftNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, CGRectGetMaxY(self.qyParm_giftImageView.frame), self.bounds.size.width, 16)];
    self.qyParm_giftNameLabel.text = @"礼物名";
    self.qyParm_giftNameLabel.textColor = [UIColor whiteColor];
    self.qyParm_giftNameLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_giftNameLabel.font = [UIFont systemFontOfSize:12];
    [self.contentView addSubview:self.qyParm_giftNameLabel];
    
    UILabel *qyParm_moneyLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, CGRectGetMaxY(self.qyParm_giftNameLabel.frame), 30, 16)];
    qyParm_moneyLabel.textColor = [UIColor whiteColor];
    qyParm_moneyLabel.font = [UIFont systemFontOfSize:12];
    qyParm_moneyLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_moneyLabel = qyParm_moneyLabel;
    [self.contentView  addSubview:qyParm_moneyLabel];
    
    UIImageView *qyParm_moneyImage = [[UIImageView alloc] initWithFrame:CGRectMake(CGRectGetMinX(qyParm_moneyLabel.frame)-4, qyParm_moneyLabel.frame.origin.y+4, 10, 10)];
    self.qyParm_moneyImage = qyParm_moneyImage;
    [self.contentView  addSubview:qyParm_moneyImage];
}

- (void)setModel:(JPGiftCellModel *)model {
    
    _model = model;
    [self.qyParm_giftImageView sd_setImageWithURL:[NSURL URLWithString:model.icon] placeholderImage:[UIImage imageNamed:@""]];

    self.qyParm_giftNameLabel.text = model.name;
    self.qyParm_bgView.backgroundColor = model.isSelected ? [UIColor orangeColor] : [UIColor clearColor];
    BOOL isCcb = [model.cost_type boolValue];
    UIImage *qyParm_img = [UIImage imageNamed:isCcb ? kHMD("Live_Red_ccb") : kHMD("Cece_live_star_small")];

    self.qyParm_moneyImage.image = qyParm_img;
    
    NSString *moneyValue = [NSString stringWithFormat:kHMD("%zd"),[model.value integerValue]/100];

    self.qyParm_moneyLabel.text = moneyValue;
    
    CGSize size = [moneyValue sizeWithAttributes:@{NSFontAttributeName:self.qyParm_moneyLabel.font}];
    CGFloat w = size.width+1;
    CGFloat labelX = (self.contentView.bounds.size.width-w+4+10)*0.5;
    self.qyParm_moneyLabel.frame = CGRectMake(labelX, CGRectGetMaxY(self.qyParm_giftNameLabel.frame), w, 16);
    CGFloat imageX = CGRectGetMinX(self.qyParm_moneyLabel.frame)-4-10;
    self.qyParm_moneyImage.frame = CGRectMake(imageX, self.qyParm_moneyLabel.frame.origin.y+4, 10, 10);
}

@end
