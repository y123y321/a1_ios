
#import "QYCLA_DecorationMallCell.h"
@interface QYCLA_DecorationMallCell ()

@property (nonatomic, weak) UIImageView *qyParm_coinImageView;
@property (nonatomic, weak) UILabel *qyParm_coinLabel;

@property (nonatomic, assign) BOOL qyParm_hideIcon;

@end

@implementation QYCLA_DecorationMallCell



- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
   
    
    UIImageView *qyParm_coinImageView = [[UIImageView alloc] init];
    [self.containerView addSubview:qyParm_coinImageView];
    self.qyParm_coinImageView = qyParm_coinImageView;
    
    
    UILabel *qyParm_coinLabel = [[UILabel alloc] init];
    qyParm_coinLabel.textColor = kTitleColor666;
    qyParm_coinLabel.font = kGlobelRegularFont(12);
    [self.containerView addSubview:qyParm_coinLabel];
    self.qyParm_coinLabel = qyParm_coinLabel;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_setCellDataWithModel:model];
    self.qyParm_hideIcon = false;
    self.qyParm_nameLabel.text = model.ornament_name;
    
    if ([model.ornament_buy_category isEqualToString:kHMD("score")]) {


        
        self.qyParm_coinImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("sweet_talk_integral")];


        self.qyParm_coinLabel.text = model.ornament_sale_score;
        
    } else if ([model.ornament_buy_category isEqualToString:kHMD("coin")]){
      

        self.qyParm_coinImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];


      
        self.qyParm_coinLabel.text = model.ornament_sale_coin;
        
    }else{
        self.qyParm_hideIcon = true;
        self.qyParm_coinLabel.text = model.ornament_subtitle;
    }
    self.qyParm_coinImageView.hidden = self.qyParm_hideIcon;

    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
   
    CGFloat nameLabelH = kScaleWidth(15);
    CGFloat marginH = kScaleWidth(7);
    CGFloat coinLabelH = kScaleWidth(14);
    CGFloat marginW = kScaleWidth(5);
    CGFloat coinImageViewW = kScaleWidth(16);
    CGFloat coinLabelW = [self.qyParm_coinLabel.text qyFunc_sizeWithFont:self.qyParm_coinLabel.font].width;
    

    CGFloat nameLabelX = 0;
    CGFloat nameLabelY = self.iconImageView.bottom + (self.containerView.height - self.iconImageView.height - nameLabelH - marginH - coinLabelH) * 0.5;
    CGFloat nameLabelW = self.containerView.width - nameLabelX * 2;
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    
    
   
    CGFloat coinLabelY = self.qyParm_nameLabel.bottom + marginH;
    
    
    CGFloat coinImageViewH = kScaleWidth(16);
    CGFloat coinImageViewX = (self.containerView.width - marginW - coinImageViewW - coinLabelW) * 0.5;
    CGFloat coinImageViewY = coinLabelY + (coinLabelH - coinImageViewH) * 0.5;
    self.qyParm_coinImageView.frame = CGRectMake(coinImageViewX, coinImageViewY, coinImageViewW, coinImageViewH);
         
     CGFloat coinLabelX = self.qyParm_coinImageView.right + marginW;
    
    self.qyParm_coinLabel.frame = CGRectMake(coinLabelX, coinLabelY, coinLabelW, coinLabelH);
    
    if (self.qyParm_hideIcon) {
        self.qyParm_coinLabel.frame = CGRectMake((self.containerView.width - coinLabelW) * 0.5, coinLabelY, coinLabelW, coinLabelH);
    }
}

@end
