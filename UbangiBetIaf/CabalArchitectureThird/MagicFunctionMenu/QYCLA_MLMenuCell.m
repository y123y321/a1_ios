
#import "QYCLA_MLMenuCell.h"

@interface QYCLA_MLMenuCell ()
@property (nonatomic, strong) UIImageView *imageViewAccessory;
@property (nonatomic, strong) UILabel *qyParm_labelTitle;
@property (nonatomic, strong) UIView *viewLine;

@end

@implementation QYCLA_MLMenuCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setQyParm_subViews];
    }
    return self;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
  
    
    CGSize imageSize = self.imageViewAccessory.hidden ? CGSizeZero:CGSizeMake(20, 20);
     self.imageViewAccessory.center = CGPointMake(10 + imageSize.width * 0.5, self.frame.size.height * 0.5);
     self.imageViewAccessory.bounds = CGRectMake(0, 0, imageSize.width, imageSize.height);
    

    CGFloat titleCenterX;
    CGFloat titleCenterY = self.frame.size.height * 0.5;
    self.qyParm_labelTitle.bounds = CGRectMake(0, 0, self.frame.size.width - 10 - imageSize.width - 10, self.frame.size.height);
    
    titleCenterX = self.imageViewAccessory.hidden?(self.frame.size.width - 10 - 10) * 0.5  + 10:(self.frame.size.width -self.imageViewAccessory.bounds.size.width - 10 - 10 - 10) * 0.5 + 10 + self.imageViewAccessory.bounds.size.width + 10;
    self.qyParm_labelTitle.center = CGPointMake(titleCenterX, titleCenterY);
    
    self.viewLine.frame = CGRectMake(10, self.contentView.bounds.size.height - 1, self.contentView.bounds.size.width - 20, 1);
}


- (void)setQyParm_subViews
{
   
    self.imageViewAccessory = [[UIImageView alloc] init];
    self.imageViewAccessory.contentMode = UIViewContentModeScaleAspectFill;
    self.imageViewAccessory.clipsToBounds = YES;
    self.imageViewAccessory.hidden = YES;
    [self.contentView addSubview:self.imageViewAccessory];

    self.qyParm_labelTitle = [[UILabel alloc] init];
    self.qyParm_labelTitle.font = [UIFont systemFontOfSize:14];
    self.qyParm_labelTitle.textColor = [UIColor whiteColor];
    self.qyParm_labelTitle.textAlignment = NSTextAlignmentLeft;
    self.qyParm_labelTitle.backgroundColor = [UIColor clearColor];
    [self.contentView addSubview:self.qyParm_labelTitle];
    
    self.viewLine = [[UIView alloc] init];
    self.viewLine.backgroundColor = MLClolor(92, 92, 92, 1);
    [self.contentView addSubview:self.viewLine];
    
}

- (void)setQyParm_menuItem:(QYCLA_MLMenuItem *)qyParm_menuItem
{
    _qyParm_menuItem = qyParm_menuItem;
    
    self.qyParm_labelTitle.text = qyParm_menuItem.title;
    self.qyParm_labelTitle.textColor = qyParm_menuItem.titleColor ? qyParm_menuItem.titleColor :[UIColor whiteColor];
    self.qyParm_labelTitle.font = [UIFont systemFontOfSize:qyParm_menuItem.qyParm_fontSzie ? qyParm_menuItem.qyParm_fontSzie : 14];

    if (qyParm_menuItem.imageNames.count > 0 && qyParm_menuItem.imageNames.count == qyParm_menuItem.qyParm_titls.count) {
          self.imageViewAccessory.image = [UIImage imageNamed:qyParm_menuItem.imageName ? qyParm_menuItem.imageName:kHMD("img3")];

          self.imageViewAccessory.hidden = NO;
        [self layoutSubviews];
    }
    self.viewLine.backgroundColor = qyParm_menuItem.separatorColor ?  qyParm_menuItem.separatorColor :MLClolor(92, 92, 92, 1);
  
    self.qyParm_labelTitle.textAlignment = self.imageViewAccessory.hidden ? NSTextAlignmentCenter : NSTextAlignmentLeft;
    
}

- (void)awakeFromNib {
    [super awakeFromNib];
    [self setQyParm_subViews];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
